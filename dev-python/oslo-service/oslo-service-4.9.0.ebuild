# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..13} )
PYPI_PN=${PN/-/.}

inherit distutils-r1 pypi

DESCRIPTION="oslo.service library"
HOMEPAGE="
	https://opendev.org/openstack/oslo.service
	https://docs.openstack.org/oslo.service
	https://pypi.org/project/oslo-service/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/debtcollector-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/greenlet-0.4.15[${PYTHON_USEDEP}]
		>=dev-python/oslo-concurrency-3.25.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-5.1.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-i18n-3.15.3[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-3.36.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.40.2[${PYTHON_USEDEP}]
		>=dev-python/paste-2.0.2[${PYTHON_USEDEP}]
		>=dev-python/pastedeploy-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/routes-2.3.1[${PYTHON_USEDEP}]
		>=dev-python/webob-1.7.1[${PYTHON_USEDEP}]
		>=dev-python/yappi-1.0[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
