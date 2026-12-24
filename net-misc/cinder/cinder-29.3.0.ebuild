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

DESCRIPTION="OpenStack Block Storage service"
HOMEPAGE="
	https://docs.openstack.org/cinder/latest/
	https://opendev.org/openstack/cinder
"
SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# All Cinder daemons (including cinder-api) run as standalone processes;
# no WSGI server is required.  Select exactly one database backend with the
# mysql or postgres USE flag.  Storage-backend specific packages (e.g. for Ceph,
# Pure Storage, ...) are extras and are not declared here.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/cachetools-4.2.1[${PYTHON_USEDEP}]
		>=dev-python/castellan-3.7.0[${PYTHON_USEDEP}]
		>=dev-python/cryptography-3.1[${PYTHON_USEDEP}]
		>=dev-python/cursive-0.2.2[${PYTHON_USEDEP}]
		>=dev-python/decorator-4.4.2[${PYTHON_USEDEP}]
		>=dev-python/distro-1.8.0[${PYTHON_USEDEP}]
		>=dev-python/eventlet-0.30.1[${PYTHON_USEDEP}]
		>=dev-python/futurist-3.2.1[${PYTHON_USEDEP}]
		>=dev-python/greenlet-0.4.16[${PYTHON_USEDEP}]
		>=dev-python/iso8601-0.1.12[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-4.2.1[${PYTHON_USEDEP}]
		>=dev-python/keystonemiddleware-9.1.0[${PYTHON_USEDEP}]
		>=dev-python/lxml-4.5.2[${PYTHON_USEDEP}]
		>=dev-python/os-brick-6.10.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-10.7.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-3.4.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-11.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-4.6.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-messaging-14.6.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-4.1.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-privsep-2.6.2[${PYTHON_USEDEP}]
		>=dev-python/oslo-reports-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-rootwrap-6.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-4.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.1.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-versionedobjects-2.4.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-vmware-3.10.0[${PYTHON_USEDEP}]
		>=dev-python/osprofiler-3.4.0[${PYTHON_USEDEP}]
		>=dev-python/packaging-20.9[${PYTHON_USEDEP}]
		>=dev-python/paramiko-2.7.2[${PYTHON_USEDEP}]
		>=dev-python/paste-3.4.3[${PYTHON_USEDEP}]
		>=dev-python/pastedeploy-2.1.0[${PYTHON_USEDEP}]
		>=dev-python/pyparsing-3.0.0[${PYTHON_USEDEP}]
		>=dev-python/python-barbicanclient-5.0.1[${PYTHON_USEDEP}]
		>=dev-python/python-glanceclient-3.2.2[${PYTHON_USEDEP}]
		>=dev-python/python-keystoneclient-4.1.1[${PYTHON_USEDEP}]
		>=dev-python/python-novaclient-18.2.0[${PYTHON_USEDEP}]
		>=dev-python/requests-2.25.1[${PYTHON_USEDEP}]
		>=dev-python/routes-2.4.1[${PYTHON_USEDEP}]
		>=dev-python/rtslib-fb-2.1.74[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.4.23[${PYTHON_USEDEP}]
		>=dev-python/stevedore-3.2.2[${PYTHON_USEDEP}]
		>=dev-python/tabulate-0.8.7[${PYTHON_USEDEP}]
		>=dev-python/taskflow-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/tenacity-6.3.1[${PYTHON_USEDEP}]
		>=dev-python/tooz-2.8.0[${PYTHON_USEDEP}]
		>=dev-python/tzdata-2022.4[${PYTHON_USEDEP}]
		>=dev-python/urllib3-2.3.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.8.6[${PYTHON_USEDEP}]
		>=dev-python/zstd-1.5.0.0[${PYTHON_USEDEP}]
	')
	acct-user/cinder
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	insinto /etc/${PN}
	doins etc/cinder/README-cinder.conf.sample \
		etc/cinder/README-policy.generate.md \
		etc/cinder/api-paste.ini \
		etc/cinder/logging_sample.conf \
		etc/cinder/resource_filters.json \
		etc/cinder/rootwrap.conf

	insinto /etc/cinder/rootwrap.d
	doins etc/cinder/rootwrap.d/*

	dodoc etc/cinder/api-httpd.conf

	cat >"${T}"/cinder-api.service <<-EOF
	[Unit]
	Description=OpenStack Cinder API service
	After=network.target

	[Service]
	Type=simple
	User=cinder
	Group=cinder
	ExecStart=/usr/bin/cinder-api
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/cinder-api.service cinder-api.service

	cat >"${T}"/cinder-scheduler.service <<-EOF
	[Unit]
	Description=OpenStack Cinder scheduler
	After=network.target

	[Service]
	Type=simple
	User=cinder
	Group=cinder
	ExecStart=/usr/bin/cinder-scheduler
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/cinder-scheduler.service cinder-scheduler.service

	cat >"${T}"/cinder-volume.service <<-EOF
	[Unit]
	Description=OpenStack Cinder volume service
	After=network.target

	[Service]
	Type=simple
	User=cinder
	Group=cinder
	ExecStart=/usr/bin/cinder-volume
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/cinder-volume.service cinder-volume.service

	cat >"${T}"/cinder-backup.service <<-EOF
	[Unit]
	Description=OpenStack Cinder backup service
	After=network.target

	[Service]
	Type=simple
	User=cinder
	Group=cinder
	ExecStart=/usr/bin/cinder-backup
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/cinder-backup.service cinder-backup.service
}

pkg_postinst() {
	elog "Before starting the Cinder services:"
	elog "  1. Configure /etc/cinder/cinder.conf.  Sample configurations are"
	elog "     available at"
	elog "     https://docs.openstack.org/cinder/latest/configuration/"
	elog "  2. Set up a database backend and run:"
	elog "       cinder-manage db sync"
	elog "       cinder-status upgrade check"
	elog "  3. Enable the units.  On controller nodes enable"
	elog "     cinder-api.service and cinder-scheduler.service; run"
	elog "     cinder-volume.service on storage nodes and"
	elog "     cinder-backup.service where backups are handled."
}