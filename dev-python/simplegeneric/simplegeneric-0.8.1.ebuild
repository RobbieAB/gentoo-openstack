# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Simple generic functions (similar to Python's own len(), pickle.dump(), etc.)"
HOMEPAGE="
	http://cheeseshop.python.org/pypi/simplegeneric
	https://pypi.org/project/simplegeneric/
"
SRC_URI="https://files.pythonhosted.org/packages/source/s/simplegeneric/simplegeneric-${PV}.zip"
S="${WORKDIR}/simplegeneric-${PV}"

LICENSE="ZPL"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	app-arch/unzip
"
