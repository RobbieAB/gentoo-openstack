# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="A component-based software defined networking framework for OpenStack"
HOMEPAGE="
	https://docs.openstack.org/os-ken/latest/
	https://pypi.org/project/os-ken/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/msgpack-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/netaddr-0.7.18[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/ovs-2.8.0[${PYTHON_USEDEP}]
		>=dev-python/packaging-20.4[${PYTHON_USEDEP}]
		>=dev-python/pbr-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/routes-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/webob-1.8.2[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
