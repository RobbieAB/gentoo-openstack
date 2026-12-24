# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
# Upstream requires Python >= 3.11, but the OpenStack client libraries in
# the main Gentoo tree (dependencies of this package) only support Python
# 3.12 and newer.
PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_SINGLE_IMPL=1

inherit distutils-r1 systemd

# The PyPI project is openstack-placement; the sdist unpacks to
# openstack_placement-${PV}.
S="${WORKDIR}/openstack_placement-${PV}"

DESCRIPTION="OpenStack Placement service"
HOMEPAGE="
	https://docs.openstack.org/placement/latest/
	https://opendev.org/openstack/placement
"
SRC_URI="https://pypi.org/packages/source/o/openstack-placement/openstack_placement-${PV}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# The Placement API is a WSGI application (placement.wsgi.api:application)
# served by a WSGI server; this ebuild installs a systemd unit running it
# under www-servers/uwsgi.  Select exactly one database backend with the
# mysql or postgres USE flag.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/jsonschema-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/keystonemiddleware-4.18.0[${PYTHON_USEDEP}]
		>=dev-python/microversion-parse-0.2.1[${PYTHON_USEDEP}]
		>=dev-python/os-resource-classes-1.1.0[${PYTHON_USEDEP}]
		>=dev-python/os-traits-3.9.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-3.26.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-6.7.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.22.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-8.6.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-4.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-3.31.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.25.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/requests-2.25.0[${PYTHON_USEDEP}]
		>=dev-python/routes-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.8.2[${PYTHON_USEDEP}]
	')
	acct-user/placement
	www-servers/uwsgi[python]
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	insinto /etc/placement
	doins etc/placement/README.rst

	cat >"${T}"/uwsgi.ini <<-EOF
	[uwsgi]
	# WSGI application serving the OpenStack Placement API.
	module = placement.wsgi.api:application

	# By default the API listens on all interfaces; restrict access with a
	# firewall or place a reverse proxy in front of it.  Use
	# 127.0.0.1:8778 to require a local reverse proxy.
	http = 0.0.0.0:8778

	master = true
	processes = 4
	thunder-lock = true
	enable-threads = true
	lazy-apps = true
	plugins = python

	# Raise the default 4k header limit, as upstream's own config does.
	buffer-size = 65535
	EOF
	newins "${T}"/uwsgi.ini uwsgi.ini

	cat >"${T}"/placement-api.service <<-EOF
	[Unit]
	Description=OpenStack Placement API
	After=network.target

	[Service]
	Type=simple
	User=placement
	Group=placement
	ExecStart=/usr/bin/uwsgi --ini /etc/placement/uwsgi.ini
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/placement-api.service placement-api.service
}

pkg_postinst() {
	elog "The Placement API is served as a WSGI application; see"
	elog "/etc/placement/uwsgi.ini and the placement-api.service unit."
	elog
	elog "Before starting the service:"
	elog "  1. Configure /etc/placement/placement.conf.  A sample is"
	elog "     described in /etc/placement/README.rst and"
	elog "     https://docs.openstack.org/placement/latest/configuration/"
	elog "  2. Set up a database backend and run:"
	elog "       placement-manage db sync"
	elog "       placement-status upgrade check"
	elog "  3. Enable the unit: systemctl enable --now placement-api.service"
}