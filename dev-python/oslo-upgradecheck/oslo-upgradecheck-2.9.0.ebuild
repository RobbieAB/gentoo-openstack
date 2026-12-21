# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..13} )
PYPI_PN=${PN/-/.}

inherit distutils-r1 pypi

DESCRIPTION="Common code for writing OpenStack upgrade checks"
HOMEPAGE="
	https://opendev.org/openstack/oslo.upgradecheck
	https://docs.openstack.org/oslo.upgradecheck
	https://pypi.org/project/oslo-upgradecheck/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/oslo-config-5.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.15.3[${PYTHON_USEDEP}]
		>=dev-python/oslo-policy-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/prettytable-3.12.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
