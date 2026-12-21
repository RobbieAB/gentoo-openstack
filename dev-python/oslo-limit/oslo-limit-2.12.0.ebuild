# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )
PYPI_PN=${PN/-/.}

inherit distutils-r1 pypi

DESCRIPTION="Limit enforcement library to assist with quota calculation."
HOMEPAGE="
	https://opendev.org/openstack/oslo.limit
	https://docs.openstack.org/oslo.limit
	https://pypi.org/project/oslo-limit/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/keystoneauth1-3.9.0[${PYTHON_USEDEP}]
		>=dev-python/openstacksdk-4.11.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-5.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.15.3[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-3.44.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
