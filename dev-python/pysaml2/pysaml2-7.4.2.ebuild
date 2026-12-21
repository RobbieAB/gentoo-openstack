# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry-core
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Python implementation of SAML Version 2 Standard"
HOMEPAGE="
	https://github.com/IdentityPython/pysaml2
	https://idpy.org
	https://pysaml2.readthedocs.io
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		<dev-python/requests-3[${PYTHON_USEDEP}]
		>=dev-python/cryptography-3.1[${PYTHON_USEDEP}]
		>=dev-python/requests-2[${PYTHON_USEDEP}]
		>=dev-python/xmlschema-1.2.1[${PYTHON_USEDEP}]
		dev-python/defusedxml[${PYTHON_USEDEP}]
		dev-python/pyopenssl[${PYTHON_USEDEP}]
		dev-python/python-dateutil[${PYTHON_USEDEP}]
		dev-python/pytz[${PYTHON_USEDEP}]
	')
"
