# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Coordination library for distributed systems."
HOMEPAGE="
	https://opendev.org/openstack/tooz
	https://docs.openstack.org/tooz
	https://pypi.org/project/tooz/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/fasteners-0.7[${PYTHON_USEDEP}]
		>=dev-python/futurist-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/msgpack-0.4.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-1.10.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-10.1.0[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.16.0[${PYTHON_USEDEP}]
		>=dev-python/tenacity-5.0.0[${PYTHON_USEDEP}]
		>=dev-python/voluptuous-0.8.9[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
