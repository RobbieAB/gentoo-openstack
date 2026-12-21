# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Taskflow structured state management library."
HOMEPAGE="
	https://opendev.org/openstack/taskflow
	https://docs.openstack.org/taskflow
	https://pypi.org/project/taskflow/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/automaton-1.9.0[${PYTHON_USEDEP}]
		>=dev-python/cachetools-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/debtcollector-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/fasteners-0.17.3[${PYTHON_USEDEP}]
		>=dev-python/futurist-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-3.2.0[${PYTHON_USEDEP}]
		>=dev-python/networkx-2.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.33.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/pydot-1.2.4[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
		>=dev-python/tenacity-6.0.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
