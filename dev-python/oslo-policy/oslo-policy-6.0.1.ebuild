# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..13} )
PYPI_PN=${PN/-/.}

inherit distutils-r1 pypi

DESCRIPTION="Oslo Policy library"
HOMEPAGE="
	https://opendev.org/openstack/oslo.policy
	https://docs.openstack.org/oslo.policy
	https://pypi.org/project/oslo-policy/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/oslo-config-6.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.22.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.15.3[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.40.0[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-5.1[${PYTHON_USEDEP}]
		>=dev-python/requests-2.14.2[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
