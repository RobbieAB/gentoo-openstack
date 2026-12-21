# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )
PYPI_NO_NORMALIZE=1

inherit distutils-r1 pypi

DESCRIPTION="Adds middleware to give some added protection against the BREACH attack in Django."
HOMEPAGE="
	http://github.com/lpomfrey/django-debreach
	https://pypi.org/project/django-debreach/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="${PYTHON_DEPS}"
