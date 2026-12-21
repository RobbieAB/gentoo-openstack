# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pbr
PYTHON_COMPAT=( python3_{12..14} )
PYPI_PN=${PN/-/.}

inherit distutils-r1 pypi

DESCRIPTION="Oslo Messaging API"
HOMEPAGE="
	https://opendev.org/openstack/oslo.messaging
	https://docs.openstack.org/oslo.messaging
	https://pypi.org/project/oslo-messaging/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/amqp-5.3.1[${PYTHON_USEDEP}]
		>=dev-python/cachetools-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/debtcollector-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/futurist-1.2.0[${PYTHON_USEDEP}]
		>=dev-python/kombu-5.2.4[${PYTHON_USEDEP}]
		>=dev-python/oslo-config-5.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-context-5.3.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-log-3.36.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-metrics-0.2.1[${PYTHON_USEDEP}]
		>=dev-python/oslo-middleware-3.31.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-serialization-2.18.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-service-4.2.0[${PYTHON_USEDEP}]
		>=dev-python/oslo-utils-3.37.0[${PYTHON_USEDEP}]
		>=dev-python/pbr-2.0.0[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-3.13[${PYTHON_USEDEP}]
		>=dev-python/stevedore-1.20.0[${PYTHON_USEDEP}]
		>=dev-python/webob-1.7.1[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	${PYTHON_DEPS}
	${DISTUTILS_DEPS}
	>=dev-python/pbr-6.1.1[${PYTHON_USEDEP}]
"
