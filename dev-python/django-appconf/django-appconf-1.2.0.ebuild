# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="A helper class for handling configuration defaults of packaged apps gracefully."
HOMEPAGE="
	https://github.com/django-compressor/django-appconf
	https://django-appconf.readthedocs.io/
	https://pypi.org/project/django_appconf/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/django[${PYTHON_USEDEP}]
	')
"
