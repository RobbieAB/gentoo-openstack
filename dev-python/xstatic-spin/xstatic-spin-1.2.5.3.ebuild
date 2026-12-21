# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )
PYPI_NO_NORMALIZE=1
PYPI_PN=XStatic-Spin

inherit distutils-r1 pypi

DESCRIPTION="Spin 1.2.5 (XStatic packaging standard)"
HOMEPAGE="
	http://fgnass.github.io/spin.js/
	https://pypi.org/project/xstatic-spin/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
