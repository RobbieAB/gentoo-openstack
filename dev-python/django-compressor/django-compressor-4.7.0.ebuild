# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Compresses linked and inline JavaScript or CSS into single cached files."
HOMEPAGE="
	https://github.com/django-compressor/django-compressor
	https://django-compressor.readthedocs.io/en/latest/
	https://pypi.org/project/django-compressor/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/django-5.2[${PYTHON_USEDEP}]
		>=dev-python/django-appconf-1.0.3[${PYTHON_USEDEP}]
		>=dev-python/rcssmin-1.2.1[${PYTHON_USEDEP}]
		>=dev-python/rjsmin-1.2.4[${PYTHON_USEDEP}]
	')
"
