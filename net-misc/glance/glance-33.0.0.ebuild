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

DESCRIPTION="OpenStack Image service"
HOMEPAGE="
	https://docs.openstack.org/glance/latest/
	https://opendev.org/openstack/glance
"
SRC_URI="https://pypi.org/packages/source/${PN:0:1}/${PN}/${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="mysql postgres"
REQUIRED_USE="^^ ( mysql postgres )"

# glance-api and glance-scrubber run as standalone daemons; no WSGI server
# is required.  Select exactly one database backend with the mysql or postgres
# USE flag.

RDEPEND="
	${PYTHON_DEPS}
	mysql? ( dev-db/mysql )
	postgres? ( dev-db/postgresql )
	$(python_gen_cond_dep '
		>=dev-python/alembic-0.9.6[${PYTHON_USEDEP}]
		>=dev-python/castellan-0.17.0[${PYTHON_USEDEP}]
		>=dev-python/cryptography-2.6.1[${PYTHON_USEDEP}]
		>=dev-python/cursive-0.2.1[${PYTHON_USEDEP}]
		>=dev-python/debtcollector-1.19.0[${PYTHON_USEDEP}]
		>=dev-python/defusedxml-0.7.1[${PYTHON_USEDEP}]
		>=dev-python/glance-store-5.3.0[${PYTHON_USEDEP}]
		>=dev-python/httplib2-0.9.1[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-3.4.0[${PYTHON_USEDEP}]
		>=dev-python/keystonemiddleware-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-4.5.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-8.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.22.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-5.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-5.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-limit-1.6.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-messaging-5.29.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-3.31.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-reports-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-4.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-upgradecheck-1.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-7.4.0[${PYTHON_USEDEP}]
		>=dev-python/osprofiler-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/paste-2.0.2[${PYTHON_USEDEP}]
		>=dev-python/pastedeploy-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/prettytable-0.7.1[${PYTHON_USEDEP}]
		>=dev-python/python-keystoneclient-3.8.0[${PYTHON_USEDEP}]
		>=dev-python/requests-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/routes-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-1.3.14[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
		>=dev-python/taskflow-4.0.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.8.1[${PYTHON_USEDEP}]
		>=dev-python/wsme-0.8.0[${PYTHON_USEDEP}]
	')
	acct-user/glance
"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_install() {
	distutils-r1_src_install

	# Glance ships working default configurations; the oslo-config-generator
	# inputs (etc/oslo-config-generator/ and etc/glance-policy-generator.conf)
	# are development helpers and are not installed.
	insinto /etc/${PN}
	doins etc/glance-api-paste.ini \
		etc/glance-api.conf \
		etc/glance-cache.conf \
		etc/glance-image-import.conf.sample \
		etc/glance-manage.conf \
		etc/glance-scrubber.conf \
		etc/glance-swift.conf.sample \
		etc/ovf-metadata.json.sample \
		etc/property-protections-policies.conf.sample \
		etc/property-protections-roles.conf.sample \
		etc/schema-image.json \
		etc/schema-image.json.extended-format-sample

	insinto /etc/glance/metadefs
	doins etc/metadefs/*

	cat >"${T}"/glance-api.service <<-EOF
	[Unit]
	Description=OpenStack Image API service
	After=network.target

	[Service]
	Type=simple
	User=glance
	Group=glance
	ExecStart=/usr/bin/glance-api
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/glance-api.service glance-api.service

	cat >"${T}"/glance-scrubber.service <<-EOF
	[Unit]
	Description=OpenStack Image scrubber
	After=network.target

	[Service]
	Type=simple
	User=glance
	Group=glance
	ExecStart=/usr/bin/glance-scrubber
	Restart=on-failure

	[Install]
	WantedBy=multi-user.target
	EOF
	systemd_newunit "${T}"/glance-scrubber.service glance-scrubber.service
}

pkg_postinst() {
	elog "Glance ships default configurations in /etc/glance/."
	elog
	elog "Before starting the service:"
	elog "  1. Review /etc/glance/glance-api.conf, in particular the store"
	elog "     configuration (the default file store location) and the"
	elog "     database connection."
	elog "  2. Set up a database backend and run:"
	elog "       glance-manage db_sync"
	elog "       glance-status upgrade check"
	elog "  3. Enable the units: systemctl enable --now glance-api.service"
	elog "     (glance-scrubber.service is optional but recommended)."
}