# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Hogan 2.0.0 (XStatic packaging standard)"
HOMEPAGE="
	http://twitter.github.io/hogan.js/
	https://pypi.org/project/xstatic-hogan/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
