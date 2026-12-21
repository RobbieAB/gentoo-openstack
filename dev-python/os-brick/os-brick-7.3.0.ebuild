# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="OpenStack Cinder brick library for managing local volume attaches"
HOMEPAGE="
	https://opendev.org/openstack/os-brick
	https://docs.openstack.org/os-brick/
	https://pypi.org/project/os-brick/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/oslo-concurrency-5.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-9.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-4.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-4.8.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-privsep-3.0.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-4.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-4.6.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-7.3.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-5.8.0[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.7.2[${PYTHON_USEDEP}]
		>=dev-python/requests-2.25.1[${PYTHON_USEDEP}]
		>=dev-python/tenacity-6.3.1[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-7.0.0[${PYTHON_USEDEP}]
"
