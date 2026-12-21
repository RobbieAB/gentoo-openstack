# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Generic Key Manager interface for OpenStack"
HOMEPAGE="
	https://opendev.org/openstack/castellan/
	https://docs.openstack.org/castellan/
	https://pypi.org/project/castellan/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/cryptography-2.7[${PYTHON_USEDEP}]
		>=dev-python/keystoneauth1-3.4.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-9.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-2.19.2[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.15.3[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-3.36.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.33.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/python-barbicanclient-5.5.0[${PYTHON_USEDEP}]
		>=dev-python/requests-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
