# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Cursive implements OpenStack-specific validation of digital signatures."
HOMEPAGE="
	https://opendev.org/openstack/cursive
	https://docs.openstack.org/cursive
	https://pypi.org/project/cursive/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/castellan-0.4.0[${PYTHON_USEDEP}]
		>=dev-python/cryptography-50.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-2.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-1.14.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-1.10.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.16.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-2.0.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
