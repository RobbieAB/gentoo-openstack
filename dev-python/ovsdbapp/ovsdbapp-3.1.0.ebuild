# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="A library for creating OVSDB applications"
HOMEPAGE="
	https://opendev.org/openstack/ovsdbapp
	https://docs.openstack.org/ovsdbapp/latest/
	https://pypi.org/project/ovsdbapp/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/fixtures-3.0.0[${PYTHON_USEDEP}]
		>=dev-python/netaddr-0.10.0[${PYTHON_USEDEP}]
		>=dev-python/ovs-2.10.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-2.0.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
