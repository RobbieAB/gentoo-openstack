# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Font-Awesome 6.2.1 (XStatic packaging standard)"
HOMEPAGE="
	https://github.com/xstatic-py/xstatic-font-awesome
	https://github.com/FortAwesome/Font-Awesome
	https://pypi.org/project/xstatic-font-awesome/
"

LICENSE="CC-BY-4.0 MIT OFL-1.1"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
