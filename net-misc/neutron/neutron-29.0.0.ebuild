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

DESCRIPTION="OpenStack Networking service"
HOMEPAGE="
	https://www.openstack.org/software/neutron/
	https://docs.openstack.org/neutron/latest/
	https://opendev.org/openstack/neutron
"
SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# The Neutron API is a WSGI application (neutron.wsgi.api:application) served
# by a WSGI server; this ebuild installs a systemd unit running it under
# www-servers/uwsgi.  Select exactly one database backend with the mysql or
# postgres USE flag.  Agent-specific runtime packages (e.g. net-misc/openvswitch)
# are not hard dependencies either; see the overlay README.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/alembic-1.18.1[${PYTHON_USEDEP}]
		>=dev-python/debtcollector-1.19.0[${PYTHON_USEDEP}]
		>=dev-python/decorator-4.1.0[${PYTHON_USEDEP}]
		>=dev-python/futurist-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/httplib2-0.22.0[${PYTHON_USEDEP}]
		>=dev-python/jinja2-2.10[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-3.14.0[${PYTHON_USEDEP}]
		>=dev-python/keystonemiddleware-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/netaddr-0.7.18[${PYTHON_USEDEP}]
		>=dev-python/neutron-lib-5.0.0[${PYTHON_USEDEP}]
		>=dev-python/openstacksdk-0.31.2[${PYTHON_USEDEP}]
		>=dev-python/os-ken-4.2.1[${PYTHON_USEDEP}]
		>=dev-python/os-resource-classes-1.1.0[${PYTHON_USEDEP}]
		>=dev-python/os-vif-3.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-cache-1.26.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-3.26.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-10.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.22.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-4.44.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.20.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-5.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-messaging-7.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-3.31.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-privsep-2.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-reports-1.18.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-rootwrap-5.15.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-5.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-4.2.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-7.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-versionedobjects-1.35.1[${PYTHON_USEDEP}]
		>=dev-python/osprofiler-2.3.0[${PYTHON_USEDEP}]
		>dev-python/ovs-3.3.0[${PYTHON_USEDEP}]
		>=dev-python/ovsdbapp-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/paste-2.0.2[${PYTHON_USEDEP}]
		>=dev-python/pastedeploy-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/pecan-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/psutil-6.1.0[${PYTHON_USEDEP}]
		>=dev-python/pyopenssl-17.1.0[${PYTHON_USEDEP}]
		>=dev-python/pyroute2-0.7.3[${PYTHON_USEDEP}]
		>=dev-python/python-designateclient-2.7.0[${PYTHON_USEDEP}]
		>=dev-python/python-novaclient-9.1.0[${PYTHON_USEDEP}]
		>=dev-python/requests-2.32.3[${PYTHON_USEDEP}]
		>=dev-python/routes-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.4.23[${PYTHON_USEDEP}]
		>=dev-python/stevedore-2.0.1[${PYTHON_USEDEP}]
		>=dev-python/tenacity-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/tooz-1.58.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.8.2[${PYTHON_USEDEP}]
	')
	acct-user/neutron
	www-servers/uwsgi[python]
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	# Note: etc/neutron/api-paste.ini is not installed; the WSGI pipeline is
	# built in-process (see uwsgi.ini) and paste deployment is legacy.
	insinto /etc/${PN}
	doins etc/README.txt etc/neutron/rootwrap.conf
	doins -r etc/neutron/rootwrap.d

	cat >"${T}"/uwsgi.ini <<-EOF
	[uwsgi]
	# WSGI application serving the OpenStack Networking API, as documented in
	# upstream's doc/source/admin/config-wsgi.rst.  The application object is
	# built by neutron.server.boot_server() around neutron.server.api.api_server.
	module = neutron.wsgi.api:application

	# By default the API listens on all interfaces; restrict access with a
	# firewall or place a reverse proxy in front of it.  Use
	# 127.0.0.1:9696 to require a local reverse proxy.
	http = 0.0.0.0:9696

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

	cat >"${T}"/neutron-api.service <<-EOF
	[Unit]
	Description=OpenStack Networking API
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/uwsgi --ini /etc/neutron/uwsgi.ini
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-api.service neutron-api.service

	cat >"${T}"/neutron-rpc-server.service <<-EOF
	[Unit]
	Description=OpenStack Networking RPC server
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/neutron-rpc-server
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-rpc-server.service neutron-rpc-server.service

	cat >"${T}"/neutron-periodic-workers.service <<-EOF
	[Unit]
	Description=OpenStack Networking periodic workers
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/neutron-periodic-workers
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-periodic-workers.service neutron-periodic-workers.service

	cat >"${T}"/neutron-openvswitch-agent.service <<-EOF
	[Unit]
	Description=OpenStack Networking Open vSwitch agent
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/neutron-openvswitch-agent
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-openvswitch-agent.service neutron-openvswitch-agent.service

	cat >"${T}"/neutron-dhcp-agent.service <<-EOF
	[Unit]
	Description=OpenStack Networking DHCP agent
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/neutron-dhcp-agent
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-dhcp-agent.service neutron-dhcp-agent.service

	cat >"${T}"/neutron-l3-agent.service <<-EOF
	[Unit]
	Description=OpenStack Networking L3 agent
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/neutron-l3-agent
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-l3-agent.service neutron-l3-agent.service

	cat >"${T}"/neutron-metadata-agent.service <<-EOF
	[Unit]
	Description=OpenStack Networking metadata agent
	After=network.target

	[Service]
	Type=simple
	User=neutron
	Group=neutron
	ExecStart=/usr/bin/neutron-metadata-agent
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/neutron-metadata-agent.service neutron-metadata-agent.service
}

pkg_postinst() {
	elog "The Neutron API is served as a WSGI application; see"
	elog "/etc/neutron/uwsgi.ini and the neutron-api.service unit."
	elog
	elog "Before starting the service:"
	elog "  1. Create /etc/neutron/neutron.conf and"
	elog "     /etc/neutron/plugins/ml2/ml2_conf.ini.  Sample configurations"
	elog "     are available at"
	elog "     https://docs.openstack.org/neutron/latest/configuration/"
	elog "  2. Set up a database backend and run: neutron-db-manage upgrade head"
	elog "  3. Validate the configuration: neutron-sanity-check"
	elog "  4. Enable the units appropriate for each node:"
	elog "     Network/controller node: neutron-api.service,"
	elog "     neutron-rpc-server.service, neutron-periodic-workers.service,"
	elog "     neutron-dhcp-agent.service, neutron-l3-agent.service and"
	elog "     neutron-metadata-agent.service"
	elog "     Compute nodes: neutron-openvswitch-agent.service"
}
