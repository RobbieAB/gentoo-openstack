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

DESCRIPTION="OpenStack Identity service"
HOMEPAGE="
	https://www.openstack.org/software/keystone/
	https://docs.openstack.org/keystone/latest/
	https://opendev.org/openstack/keystone
"
SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# The Keystone API is a WSGI application (keystone.wsgi.api:application)
# served by a WSGI server; this ebuild installs a systemd unit running it
# under www-servers/uwsgi.  Select exactly one database backend with the
# mysql or postgres USE flag.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/bcrypt-3.1.3[${PYTHON_USEDEP}]
		>=dev-python/cryptography-2.7[${PYTHON_USEDEP}]
		>=dev-python/dogpile-cache-1.0.2[${PYTHON_USEDEP}]
		>=dev-python/flask-1.0.2[${PYTHON_USEDEP}]
		>=dev-python/flask-restful-0.3.5[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/keystonemiddleware-7.0.0[${PYTHON_USEDEP}]
		>=dev-python/msgpack-0.5.0[${PYTHON_USEDEP}]
		>=dev-python/oauthlib-0.6.2[${PYTHON_USEDEP}]
		>=dev-python/oslo-cache-1.26.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-6.8.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.22.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.15.3[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-3.44.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-messaging-5.29.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-3.31.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.33.0[${PYTHON_USEDEP}]
		>=dev-python/osprofiler-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/pycadf-1.1.0[${PYTHON_USEDEP}]
		>=dev-python/pyjwt-1.6.1[${PYTHON_USEDEP}]
		>=dev-python/pysaml2-5.0.0[${PYTHON_USEDEP}]
		>=dev-python/python-keystoneclient-3.8.0[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.7.1[${PYTHON_USEDEP}]
		>=dev-python/werkzeug-0.15.0[${PYTHON_USEDEP}]
	')
	acct-user/keystone
	www-servers/uwsgi[python]
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	insinto /etc/${PN}
	doins etc/README.txt etc/logging.conf.sample etc/sso_callback_template.html

	cat >"${T}"/uwsgi.ini <<-EOF
	[uwsgi]
	# WSGI application serving the OpenStack Keystone API.
	module = keystone.wsgi.api:application

	# By default the API listens on all interfaces; restrict access with a
	# firewall or place a reverse proxy in front of it.  Use
	# 127.0.0.1:5000 to require a local reverse proxy.
	http = 0.0.0.0:5000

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

	cat >"${T}"/keystone-api.service <<-EOF
	[Unit]
	Description=OpenStack Keystone API
	After=network.target

	[Service]
	Type=simple
	User=keystone
	Group=keystone
	ExecStart=/usr/bin/uwsgi --ini /etc/keystone/uwsgi.ini
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/keystone-api.service keystone-api.service
}

pkg_postinst() {
	elog "The Keystone API is served as a WSGI application; see"
	elog "/etc/keystone/uwsgi.ini and the keystone-api.service unit."
	elog
	elog "Before starting the service:"
	elog "  1. Configure /etc/keystone/keystone.conf.  Sample configurations are"
	elog "     available at"
	elog "     https://docs.openstack.org/keystone/latest/configuration/"
	elog "  2. Set up a database backend and run: keystone-manage db_sync"
	elog "  3. Enable the unit: systemctl enable --now keystone-api.service"
}