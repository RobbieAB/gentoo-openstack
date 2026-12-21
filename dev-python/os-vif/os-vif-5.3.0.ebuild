# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="A library for plugging and unplugging virtual interfaces in OpenStack."
HOMEPAGE="
	https://opendev.org/openstack/os_vif
	https://docs.openstack.org/os_vif
	https://pypi.org/project/os-vif/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/debtcollector-1.19.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-3.20.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-6.8.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-3.30.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-privsep-1.23.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.20.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-versionedobjects-3.10.2[${PYTHON_USEDEP}]
		>=dev-python/ovsdbapp-0.12.1[${PYTHON_USEDEP}]
		>=dev-python/pbr-3.0.0[${PYTHON_USEDEP}]
		>=dev-python/pyroute2-0.5.13[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
