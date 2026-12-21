# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Highly concurrent networking library"
HOMEPAGE="
	https://github.com/eventlet/eventlet
	https://eventlet.readthedocs.io/
	https://pypi.org/project/eventlet/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/dnspython-1.15.0[${PYTHON_USEDEP}]
		>=dev-python/greenlet-1.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/hatch-vcs-0.3[${PYTHON_USEDEP}]
	>=dev-python/hatchling-1.12.2[${PYTHON_USEDEP}]
"

export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
