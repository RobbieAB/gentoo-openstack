# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
PYPI_NO_NORMALIZE=1
PYPI_PN=Flask-RESTful

inherit distutils-r1 pypi

DESCRIPTION="Simple framework for creating REST APIs"
HOMEPAGE="
	https://github.com/flask-restful/flask-restful
	https://www.github.com/flask-restful/flask-restful/
	https://pypi.org/project/flask-restful/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/aniso8601-0.82[${PYTHON_USEDEP}]
		>=dev-python/flask-0.8[${PYTHON_USEDEP}]
		>=dev-python/six-1.3.0[${PYTHON_USEDEP}]
		dev-python/pytz[${PYTHON_USEDEP}]
	')
"
