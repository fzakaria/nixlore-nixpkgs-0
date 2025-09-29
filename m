From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pyicu: 2.15.2 -> 2.15.3
Date: Mon, 29 Sep 2025 19:15:11 +0000
Message-ID: <444959.c3348677079@nixpkgs.nixlore.dev>
In-Reply-To: <444959@nixpkgs.nixlore.dev>
References: <444959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444959#issuecomment-3348677079
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444959`
Commit: `2599f0c64d41a072d710afc8982b5e0d2c2d96fe`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- skytemple
- skytemple.dist

  :x: 22 packages failed to build:

- beetsPackages.audible
- beetsPackages.audible.dist
- beetsPackages.filetote
- beetsPackages.filetote.dist
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- python313Packages.atopile
- python313Packages.atopile.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- upsies
- upsies.dist

  :white_check_mark: 263 packages built:

- alpaca
- calibre-web
- calibre-web.dist
- comic-mandown
- comic-mandown.dist
- csvkit
- csvkit.dist
- cum
- cum.dist
- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- gramps
- gramps.dist
- i3-resurrect
- i3-resurrect.dist
- kcc
- kcc.dist
- komikku
- localstack
- localstack.dist
- mokuro
- mokuro.dist
- multiqc
- multiqc.dist
- nominatim
- nominatim.dist
- ocrodjvu
- ocrodjvu.dist
- octodns
- octodns-providers.bind
- octodns-providers.bind.dist
- octodns-providers.cloudflare
- octodns-providers.cloudflare.dist
- octodns-providers.ddns
- octodns-providers.ddns.dist
- octodns-providers.gandi
- octodns-providers.gandi.dist
- octodns-providers.hetzner
- octodns-providers.hetzner.dist
- octodns-providers.ovh
- octodns-providers.ovh.dist
- octodns-providers.powerdns
- octodns-providers.powerdns.dist
- octodns-providers.transip
- octodns-providers.transip.dist
- octodns.dist
- pandoc-include
- pandoc-include.dist
- paperwork
- paperwork.dist
- playonlinux
- pyocd (python313Packages.pyocd)
- pyocd.dist (python313Packages.pyocd.dist)
- python312Packages.agate
- python312Packages.agate-dbf
- python312Packages.agate-dbf.dist
- python312Packages.agate-excel
- python312Packages.agate-excel.dist
- python312Packages.agate-sql
- python312Packages.agate-sql.dist
- python312Packages.agate.dist
- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.apeye-core
- python312Packages.apeye-core.dist
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.apispec-webframeworks.dist
- python312Packages.apispec.dist
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.compliance-trestle
- python312Packages.compliance-trestle.dist
- python312Packages.consolekit
- python312Packages.consolekit.dist
- python312Packages.datamodel-code-generator
- python312Packages.datamodel-code-generator.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.dist-meta
- python312Packages.dist-meta.dist
- python312Packages.dom-toml
- python312Packages.dom-toml.dist
- python312Packages.domdf-python-tools
- python312Packages.domdf-python-tools.dist
- python312Packages.fingerprints
- python312Packages.fingerprints.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.natsort
- python312Packages.natsort.dist
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.nominatim-api
- python312Packages.nominatim-api.dist
- python312Packages.normality
- python312Packages.normality.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.prance
- python312Packages.prance.dist
- python312Packages.pyicu
- python312Packages.pyicu.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.pyocd
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyocd.dist
- python312Packages.pyproject-parser
- python312Packages.pyproject-parser.dist
- python312Packages.rigour
- python312Packages.rigour.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.scanpy
- python312Packages.scanpy.dist
- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python312Packages.sdjson
- python312Packages.sdjson.dist
- python312Packages.seedir
- python312Packages.seedir.dist
- python312Packages.shippinglabel
- python312Packages.shippinglabel.dist
- python312Packages.slob
- python312Packages.slob.dist
- python312Packages.spsdk
- python312Packages.spsdk-pyocd
- python312Packages.spsdk-pyocd.dist
- python312Packages.spsdk.dist
- python312Packages.whey
- python312Packages.whey-pth
- python312Packages.whey-pth.dist
- python312Packages.whey.dist
- python313Packages.agate
- python313Packages.agate-dbf
- python313Packages.agate-dbf.dist
- python313Packages.agate-excel
- python313Packages.agate-excel.dist
- python313Packages.agate-sql
- python313Packages.agate-sql.dist
- python313Packages.agate.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apeye-core
- python313Packages.apeye-core.dist
- python313Packages.apispec
- python313Packages.apispec-webframeworks
- python313Packages.apispec-webframeworks.dist
- python313Packages.apispec.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.consolekit
- python313Packages.consolekit.dist
- python313Packages.datamodel-code-generator
- python313Packages.datamodel-code-generator.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.dist-meta
- python313Packages.dist-meta.dist
- python313Packages.dom-toml
- python313Packages.dom-toml.dist
- python313Packages.domdf-python-tools
- python313Packages.domdf-python-tools.dist
- python313Packages.fingerprints
- python313Packages.fingerprints.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.natsort
- python313Packages.natsort.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.nominatim-api
- python313Packages.nominatim-api.dist
- python313Packages.normality
- python313Packages.normality.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.prance
- python313Packages.prance.dist
- python313Packages.pyicu
- python313Packages.pyicu.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.pyocd-pemicro
- python313Packages.pyocd-pemicro.dist
- python313Packages.pyproject-parser
- python313Packages.pyproject-parser.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.sdjson
- python313Packages.sdjson.dist
- python313Packages.seedir
- python313Packages.seedir.dist
- python313Packages.shippinglabel
- python313Packages.shippinglabel.dist
- python313Packages.slob
- python313Packages.slob.dist
- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python313Packages.spsdk-pyocd.dist
- python313Packages.spsdk.dist
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.whey-pth.dist
- python313Packages.whey.dist
- render50
- render50.dist
- rimsort
- sigal
- sigal.dist
- stig
- stig.dist
- streamcontroller
- tauon
- tauon.dist
- tribler
- tribler.dist
- xdxf2slob
- xdxf2slob.dist

---

Error logs: `x86_64-linux`

python313Packages.atopile
<pre>............................x....xx.......x.....error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fff22ebf890>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
.....x.................error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fff219f60d0>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
. [ 96%]
.........xerror uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fff219f6ad0>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
x......................F....................                   [100%]/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: <function gc_cumulative_time.<locals>.gc_callback at 0x7fff21bade40>

Traceback (most recent call last):
  File "/nix/store/b6c78k0jpa27xq81m45vl8gxbmj7mh1b-python3.13-hypothesis-6.136.9/lib/python3.13/site-packages/hypothesis/internal/conjecture/junkdrawer.py", line 511, in gc_callback
    now = _perf_counter()
KeyboardInterrupt

Enable tracemalloc to get traceback where the object was allocated.
See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

=================================== FAILURES ===================================
/nix/store/9kwpfmk5awi9ag2n4dfp4z77gv4p0s5r-python3.13-atopile-0.11.2/lib/python3.13/site-packages/faebryk/core/pathfinder.py:41: Failed: Timeout (>10.0s) from pytest-timeout.
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_regression_rp2040_usb_diffpair - Failed: Timeout (>10.0s) from pytest-timeout.
====== 1 failed, 1301 passed, 27 skipped, 21 xfailed in 103.85s (0:01:43) ======</pre>
