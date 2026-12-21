# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="JQuery.TableSorter 2.14.5 (XStatic packaging standard)"
HOMEPAGE="
	https://github.com/Mottie/tablesorter
	https://pypi.org/project/xstatic-jquery-tablesorter/
"

LICENSE="|| ( MIT GPL-2+ )"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
