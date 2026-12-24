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

DESCRIPTION="Django-based web dashboard for OpenStack"
HOMEPAGE="
	https://www.openstack.org/software/horizon/
	https://docs.openstack.org/horizon/latest/
	https://opendev.org/openstack/horizon
"
SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# Horizon has no daemon; its WSGI application
# (openstack_dashboard.wsgi:application) is served by a WSGI server.  This
# ebuild installs a systemd unit running it under www-servers/uwsgi.
# Administrators deploying under Apache or another WSGI-capable server can
# ignore the unit.  Select exactly one database backend with the mysql or
# postgres USE flag.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/babel-2.6.0[${PYTHON_USEDEP}]
		>=dev-python/django-4.2[${PYTHON_USEDEP}]
		>=dev-python/django-compressor-4.4[${PYTHON_USEDEP}]
		>=dev-python/django-debreach-1.4.2[${PYTHON_USEDEP}]
		>=dev-python/futurist-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/iso8601-0.1.11[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-4.3.1[${PYTHON_USEDEP}]
		>=dev-python/libsass-0.23.0[${PYTHON_USEDEP}]
		>=dev-python/netaddr-0.7.18[${PYTHON_USEDEP}]
		>=dev-python/openstacksdk-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-8.8.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-4.5.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-4.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-7.0.0[${PYTHON_USEDEP}]
		>=dev-python/osprofiler-3.4.2[${PYTHON_USEDEP}]
		>=dev-python/python-cinderclient-8.0.0[${PYTHON_USEDEP}]
		>=dev-python/python-glanceclient-2.8.0[${PYTHON_USEDEP}]
		>=dev-python/python-keystoneclient-3.22.0[${PYTHON_USEDEP}]
		>=dev-python/python-novaclient-9.1.0[${PYTHON_USEDEP}]
		>=dev-python/python-swiftclient-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-6.0[${PYTHON_USEDEP}]
		>=dev-python/qrcode-8.2[${PYTHON_USEDEP}]
		>=dev-python/requests-2.25.1[${PYTHON_USEDEP}]
		>=dev-python/semantic-version-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-angular-1.8.2.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-angular-bootstrap-2.2.0.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-angular-fileupload-12.0.4.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-angular-gettext-2.3.8.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-angular-lrdragndrop-1.0.2.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-angular-schema-form-0.8.13.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-bootstrap-datepicker-1.3.1.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-bootstrap-scss-3.3.7.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-bootswatch-3.3.7.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-d3-3.5.17.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-font-awesome-6.2.1.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-hogan-2.0.0.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jasmine-2.4.1.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jquery-3.5.1.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jquery-migrate-3[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jquery-quicksearch-2.0.3.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jquery-tablesorter-2.14.5.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jquery-ui-1.13.0.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-jsencrypt-2.3.1.1[${PYTHON_USEDEP}]
		>=dev-python/xstatic-mdi-1.6.50.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-objectpath-1.2.1.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-rickshaw-1.5.0.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-roboto-fontface-0.5.0.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-smart-table-1.4.13.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-spin-1.2.5.2[${PYTHON_USEDEP}]
		>=dev-python/xstatic-term-js-0.0.7.0[${PYTHON_USEDEP}]
		>=dev-python/xstatic-tv4-1.2.7.0[${PYTHON_USEDEP}]
	')
	>=dev-python/pillow-9.1.0
	acct-user/horizon
	www-servers/uwsgi[python]
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	insinto /etc/${PN}
	doins "${S}"/openstack_dashboard/local/local_settings.py.example

	cat >"${T}"/uwsgi.ini <<-EOF
	[uwsgi]
	# WSGI application serving the OpenStack Horizon dashboard.
	module = openstack_dashboard.wsgi:application

	# By default the dashboard listens on all interfaces on port 8000.
	# Ports 80/443 should be handled by a reverse proxy in front of it,
	# or by binding to a privileged port when running as root.
	http = 0.0.0.0:8000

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

	cat >"${T}"/horizon.service <<-EOF
	[Unit]
	Description=OpenStack Horizon dashboard
	After=network.target

	[Service]
	Type=simple
	User=horizon
	Group=horizon
	ExecStart=/usr/bin/uwsgi --ini /etc/horizon/uwsgi.ini
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/horizon.service horizon.service
}

pkg_postinst() {
	elog "Horizon is served as a WSGI application; see /etc/horizon/uwsgi.ini"
	elog "and the horizon.service unit.  Administrators deploying under Apache"
	elog "or another WSGI-capable server can ignore the unit."
	elog
	elog "Before starting the service:"
	elog "  1. Adapt /etc/horizon/local_settings.py.example (SECRET_KEY,"
	elog "     OPENSTACK_HOST, and the OpenStack service endpoints; see"
	elog "     https://docs.openstack.org/horizon/latest/install/) and place"
	elog "     the result where openstack_dashboard's settings expect it,"
	elog "     i.e. openstack_dashboard/local/local_settings.py within the"
	elog "     installation prefix."
	elog "  2. Collect the Django static files before starting:"
	elog "     manage.py collectstatic"
	elog "  3. Enable the unit: systemctl enable --now horizon.service"
}