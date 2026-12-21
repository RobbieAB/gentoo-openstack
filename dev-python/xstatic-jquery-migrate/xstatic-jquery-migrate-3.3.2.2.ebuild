# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="JQuery-Migrate 3.3.2 (XStatic packaging standard)"
HOMEPAGE="
	https://github.com/jquery/jquery-migrate
	https://pypi.org/project/xstatic-jquery-migrate/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
