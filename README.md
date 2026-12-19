# gentoo-openstack

A Gentoo overlay packaging the OpenStack services needed to run a basic
OpenStack cloud: VM lifecycle (Nova), networking (Neutron), block storage
(Cinder), images (Glance), identity (Keystone), resource placement
(Placement), and the web dashboard (Horizon).

## Usage

Add the overlay to `/etc/portage/repos.conf`:

    [gentoo-openstack]
    location = /var/db/repos/gentoo-openstack
    masters = gentoo
    auto-sync = false

Then generate the (thin) Manifest before the first merge:

    egencache --repo=gentoo-openstack --update

## Packages

| Package                | Version | Role                                        |
|------------------------|---------|---------------------------------------------|
| net-misc/keystone      | 30.0.0  | OpenStack Identity service                  |
| net-misc/nova          | 34.1.0  | OpenStack Compute service                   |
| net-misc/neutron       | 29.0.0  | OpenStack Networking service                |
| net-misc/cinder        | 29.3.0  | OpenStack Block Storage service             |
| net-misc/glance        | 33.0.0  | OpenStack Image service                     |
| net-misc/placement     | 16.0.0  | OpenStack Placement service                 |
| www-apps/horizon       | 27.0.0  | Django-based web dashboard for OpenStack    |
| acct-user/&lt;svc&gt;      | 0       | Service accounts (dynamically allocated IDs)|
| acct-group/&lt;svc&gt;     | 0       | Service groups (dynamically allocated IDs)  |

`<svc>` is one of keystone, nova, neutron, cinder, glance, placement,
horizon.

### Installed systemd units

No unit is enabled automatically; enable what each node role needs (the
`pkg_postinst` of each package documents the split).

| Package   | Units                                                                                             |
|-----------|---------------------------------------------------------------------------------------------------|
| keystone  | keystone-api (uwsgi)                                                                              |
| nova      | nova-api, nova-api-metadata (uwsgi); nova-compute, nova-conductor, nova-scheduler, nova-novncproxy|
| neutron   | neutron-api (uwsgi); neutron-rpc-server, neutron-periodic-workers, neutron-openvswitch-agent, neutron-dhcp-agent, neutron-l3-agent, neutron-metadata-agent |
| cinder    | cinder-api, cinder-scheduler, cinder-volume, cinder-backup                                        |
| glance    | glance-api, glance-scrubber                                                                       |
| placement | placement-api (uwsgi)                                                                             |
| horizon   | horizon (uwsgi; can be ignored when deploying under Apache/mod_wsgi)                              |

WSGI-only APIs (keystone, nova, neutron, placement, horizon) are served by
`www-servers/uwsgi`; make sure it is built with `USE=python`.

## Client libraries and the openstack CLI

The service client libraries and the unified command-line client are
**not** part of this overlay: the main Gentoo tree already packages them
at the current upstream versions, and repackaging the same Python modules
under different package names would collide.  The service ebuilds depend
on the tree's atoms:

| Tree package                        | Version | Provides            |
|-------------------------------------|---------|---------------------|
| dev-python/python-keystoneclient    | 6.0.0   | Keystone client lib |
| dev-python/python-glanceclient      | 4.14.0  | Glance client lib   |
| dev-python/python-novaclient        | 18.13.1 | Nova client lib     |
| dev-python/python-neutronclient     | 14.1.0  | Neutron client lib  |
| dev-python/python-cinderclient      | 9.10.0  | Cinder client lib   |
| dev-python/python-openstackclient   | 10.7.0  | `openstack` CLI     |

## Python compatibility

Upstream requires Python >= 3.11, but the OpenStack client libraries in
the main tree only support Python 3.12 and newer.  All packages in this
overlay are therefore restricted to `python3_12` and `python3_13`
(single-impl builds; select one via `PYTHON_SINGLE_TARGET`).

## Missing dependencies (known gaps)

The ebuilds declare their full direct dependency sets honestly (taken
from each sdist's metadata), but several of those packages are not in
the main Gentoo tree and are not packaged here yet.  Until they are
packaged, the corresponding services cannot be installed.  Most
transitive dependencies of the missing packages are missing as well.

Notable gaps, grouped:

* **oslo libraries**: oslo-cache, oslo-concurrency, oslo-db, oslo-limit,
  oslo-messaging, oslo-middleware, oslo-policy, oslo-privsep,
  oslo-reports, oslo-rootwrap, oslo-service, oslo-upgradecheck,
  oslo-versionedobjects, oslo-vmware
* **OpenStack middleware/libraries**: keystonemiddleware, osprofiler,
  castellan, cursive, futurist, taskflow, tooz, os-brick, glance-store,
  wsme, microversion-parse, flask-restful, pycadf, pysaml2, eventlet,
  zstd
* **Neutron-specific**: neutron-lib, os-ken, os-vif, ovsdbapp,
  os-resource-classes, os-traits, python-designateclient
* **Cinder-specific**: python-barbicanclient
* **Horizon-specific**: django-compressor, django-debreach, and the
  `dev-python/xstatic-*` set (no xstatic packages remain in the tree)

Common dependencies that *are* in the main tree include keystoneauth1,
openstacksdk, osc-lib, oslo-config, oslo-context, oslo-i18n, oslo-log,
oslo-serialization, oslo-utils, ovs, django, sqlalchemy, webob, and the
usual suspects (requests, stevedore, etc.).

## Other notes

* Database backends (e.g. `dev-db/mariadb`, `dev-db/postgresql`) and the
  messaging transport (e.g. `net-misc/rabbitmq-server`) are administrator
  choices and are deliberately not hard dependencies.
* Node-role specific packages (e.g. `app-emulation/libvirt` for compute
  nodes, `net-misc/openvswitch` for OVS agents, storage-backend packages
  for cinder-volume) are not hard dependencies either.
* Glance ships working default configurations in `/etc/glance/`; the
  other services need their main configuration created from the samples
  at `https://docs.openstack.org/<service>/latest/configuration/`
  (rootwrap and logging samples are installed by the ebuilds).
* Service packages are keyworded `~amd64 ~arm64 ~ppc64`; account and group
  packages inherit their eclasses' keywords. The ebuilds have not been
  build-tested on a live system yet.

## Maintainer

RobbieAB (<1799364+RobbieAB@users.noreply.github.com>)