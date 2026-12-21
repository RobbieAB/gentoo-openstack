# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Neutron shared routines and utilities"
HOMEPAGE="
	https://docs.openstack.org/neutron-lib
	https://pypi.org/project/neutron-lib/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/debtcollector-3.0.0[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-3.14.0[${PYTHON_USEDEP}]
		>=dev-python/netaddr-0.7.18[${PYTHON_USEDEP}]
		>=dev-python/os-ken-0.3.0[${PYTHON_USEDEP}]
		>=dev-python/os-traits-0.9.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-3.26.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-8.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.22.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-db-12.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.20.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-4.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-messaging-14.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.25.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-1.24.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-7.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-versionedobjects-1.31.2[${PYTHON_USEDEP}]
		>=dev-python/osprofiler-1.4.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-4.0.0[${PYTHON_USEDEP}]
		>=dev-python/pecan-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/setproctitle-1.1.10[${PYTHON_USEDEP}]
		>=dev-python/sqlalchemy-2.0.5[${PYTHON_USEDEP}]
		>=dev-python/stevedore-5.6.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.7.1[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
