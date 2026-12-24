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

DESCRIPTION="OpenStack Compute service"
HOMEPAGE="
	https://www.openstack.org/software/nova/
	https://docs.openstack.org/nova/latest/
	https://opendev.org/openstack/nova
"
SRC_URI="https://pypi.org/packages/source/n/nova/nova-${PV}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# Nova no longer ships a nova-api daemon: the Compute API (nova.wsgi.osapi_compute,
# port 8774) and the Metadata API (nova.wsgi.metadata, port 8775) are WSGI
# applications served by a WSGI server; this ebuild installs systemd units
# running them under www-servers/uwsgi.  The nova-compute, nova-conductor,
# nova-scheduler, and nova-novncproxy daemons are installed as systemd units
# as well.  Select exactly one database backend with the mysql or postgres
# USE flag.  A messaging transport is selected by the administrator and is
# not a hard dependency.  The hypervisor support (e.g. app-emulation/libvirt)
# is a compute-node specific choice and is not a hard dependency either; see
# the overlay README.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/alembic-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/castellan-0.16.0[${PYTHON_USEDEP}]
		>=dev-python/cryptography-2.7[${PYTHON_USEDEP}]
		>=dev-python/cursive-0.2.1[${PYTHON_USEDEP}]
		>=dev-python/decorator-4.1.0[${PYTHON_USEDEP}]
		>=dev-python/eventlet-0.30.1[${PYTHON_USEDEP}]
		>=dev-python/futurist-3.2.1[${PYTHON_USEDEP}]
		>=dev-python/greenlet-0.4.15[${PYTHON_USEDEP}]
		>=dev-python/jinja2-2.10[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-4.0.0[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-5.16.0[${PYTHON_USEDEP}]
		>=dev-python/keystonemiddleware-4.20.0[${PYTHON_USEDEP}]
		>=dev-python/lxml-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/microversion-parse-0.2.1[${PYTHON_USEDEP}]
		>=dev-python/netaddr-0.7.18[${PYTHON_USEDEP}]
		>=dev-python/openstacksdk-4.4.0[${PYTHON_USEDEP}]
		>=dev-python/os-brick-6.10.0[${PYTHON_USEDEP}]
		>=dev-python/os-resource-classes-1.1.0[${PYTHON_USEDEP}]
		>=dev-python/os-service-types-1.7.0[${PYTHON_USEDEP}]
		>=dev-python/os-traits-3.8.0[${PYTHON_USEDEP}]
		>=dev-python/os-vif-3.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-cache-1.26.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-5.0.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-9.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-3.4.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-10.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-limit-2.9.2[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-4.6.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-messaging-14.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-3.31.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-privsep-3.11.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-reports-1.18.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-rootwrap-5.15.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-4.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-8.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-versionedobjects-3.12.0[${PYTHON_USEDEP}]
		>=dev-python/paramiko-2.7.1[${PYTHON_USEDEP}]
		>=dev-python/paste-2.0.2[${PYTHON_USEDEP}]
		>=dev-python/pastedeploy-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/prettytable-0.7.1[${PYTHON_USEDEP}]
		>=dev-python/psutil-3.2.2[${PYTHON_USEDEP}]
		>=dev-python/python-cinderclient-4.0.1[${PYTHON_USEDEP}]
		>=dev-python/python-dateutil-2.7.0[${PYTHON_USEDEP}]
		>=dev-python/python-glanceclient-4.7.0[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-5.1[${PYTHON_USEDEP}]
		>=dev-python/requests-2.25.1[${PYTHON_USEDEP}]
		>=dev-python/retrying-1.3.3[${PYTHON_USEDEP}]
		>=dev-python/rfc3986-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/routes-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.4.13[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
		>=dev-python/tooz-1.58.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.8.2[${PYTHON_USEDEP}]
		>=dev-python/websockify-0.9.0[${PYTHON_USEDEP}]
	')
	acct-user/nova
	www-servers/uwsgi[python]
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	insinto /etc/nova
	doins etc/nova/rootwrap.conf etc/nova/logging_sample.conf
	doins etc/nova/README-nova.conf.txt etc/nova/README-policy.yaml.txt

	insinto /etc/nova/rootwrap.d
	doins etc/nova/rootwrap.d/*

	cat >"${T}"/uwsgi-osapi.ini <<-EOF
	[uwsgi]
	# WSGI application serving the OpenStack Nova Compute API.
	module = nova.wsgi.osapi_compute:application

	# By default the API listens on all interfaces; restrict access with a
	# firewall or place a reverse proxy in front of it.  Use
	# 127.0.0.1:8774 to require a local reverse proxy.
	http = 0.0.0.0:8774

	master = true
	processes = 4
	thunder-lock = true
	enable-threads = true
	lazy-apps = true
	plugins = python

	# Raise the default 4k header limit, as upstream's own config does.
	buffer-size = 65535
	EOF
	newins "${T}"/uwsgi-osapi.ini uwsgi-osapi.ini

	cat >"${T}"/uwsgi-metadata.ini <<-EOF
	[uwsgi]
	# WSGI application serving the OpenStack Nova Metadata API.
	module = nova.wsgi.metadata:application

	# By default the API listens on all interfaces; restrict access with a
	# firewall or place a reverse proxy in front of it.  Use
	# 127.0.0.1:8775 to require a local reverse proxy.
	http = 0.0.0.0:8775

	master = true
	processes = 4
	thunder-lock = true
	enable-threads = true
	lazy-apps = true
	plugins = python

	# Raise the default 4k header limit, as upstream's own config does.
	buffer-size = 65535
	EOF
	newins "${T}"/uwsgi-metadata.ini uwsgi-metadata.ini

	cat >"${T}"/nova-api.service <<-EOF
	[Unit]
	Description=OpenStack Nova Compute API
	After=network.target

	[Service]
	Type=simple
	User=nova
	Group=nova
	ExecStart=/usr/bin/uwsgi --ini /etc/nova/uwsgi-osapi.ini
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/nova-api.service nova-api.service

	cat >"${T}"/nova-api-metadata.service <<-EOF
	[Unit]
	Description=OpenStack Nova Metadata API
	After=network.target

	[Service]
	Type=simple
	User=nova
	Group=nova
	ExecStart=/usr/bin/uwsgi --ini /etc/nova/uwsgi-metadata.ini
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/nova-api-metadata.service nova-api-metadata.service

	cat >"${T}"/nova-compute.service <<-EOF
	[Unit]
	Description=OpenStack Nova Compute daemon
	After=network.target

	[Service]
	Type=simple
	User=nova
	Group=nova
	ExecStart=/usr/bin/nova-compute
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/nova-compute.service nova-compute.service

	cat >"${T}"/nova-conductor.service <<-EOF
	[Unit]
	Description=OpenStack Nova Conductor daemon
	After=network.target

	[Service]
	Type=simple
	User=nova
	Group=nova
	ExecStart=/usr/bin/nova-conductor
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/nova-conductor.service nova-conductor.service

	cat >"${T}"/nova-scheduler.service <<-EOF
	[Unit]
	Description=OpenStack Nova Scheduler daemon
	After=network.target

	[Service]
	Type=simple
	User=nova
	Group=nova
	ExecStart=/usr/bin/nova-scheduler
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/nova-scheduler.service nova-scheduler.service

	cat >"${T}"/nova-novncproxy.service <<-EOF
	[Unit]
	Description=OpenStack Nova noVNC proxy
	After=network.target

	[Service]
	Type=simple
	User=nova
	Group=nova
	ExecStart=/usr/bin/nova-novncproxy
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/nova-novncproxy.service nova-novncproxy.service
}

pkg_postinst() {
	elog "Nova has no nova-api daemon anymore: the Compute API (port 8774) and"
	elog "the Metadata API (port 8775) are served as WSGI applications; see"
	elog "/etc/nova/uwsgi-osapi.ini, /etc/nova/uwsgi-metadata.ini and the"
	elog "nova-api.service / nova-api-metadata.service units."
	elog
	elog "Before starting the service:"
	elog "  1. Configure /etc/nova/nova.conf.  Sample configurations are"
	elog "     available at"
	elog "     https://docs.openstack.org/nova/latest/configuration/"
	elog "  2. Set up a database backend and run:"
	elog "       nova-manage api_db sync"
	elog "       nova-manage db sync"
	elog "       nova-status upgrade check"
	elog "  3. Enable the units.  On controller nodes enable nova-api.service,"
	elog "     nova-api-metadata.service, nova-conductor.service,"
	elog "     nova-scheduler.service and nova-novncproxy.service; on compute"
	elog "     nodes enable nova-compute.service."
}