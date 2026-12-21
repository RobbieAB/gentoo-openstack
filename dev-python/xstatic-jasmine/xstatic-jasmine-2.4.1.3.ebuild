# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Jasmine 2.4.1 (XStatic packaging standard)"
HOMEPAGE="
	http://jasmine.github.io/
	https://pypi.org/project/xstatic-jasmine/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
