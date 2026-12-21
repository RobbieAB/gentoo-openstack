# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="jquery-ui 1.13.0 (XStatic packaging standard)"
HOMEPAGE="
	http://jqueryui.com/
	https://pypi.org/project/xstatic-jquery-ui/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/xstatic-jquery[${PYTHON_USEDEP}]
	')
"
