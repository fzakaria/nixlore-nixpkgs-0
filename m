From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopandas: 1.1.4 -> 1.2.0
Date: Sun, 08 Nov 2026 01:07:05 +0000
Message-ID: <584702.c6715421994@nixpkgs.nixlore.dev>
In-Reply-To: <584702@nixpkgs.nixlore.dev>
References: <584702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584702#issuecomment-6715421994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584702`
Commit: `8baca62aaeeb1af7539bc9dd88aa040513b4ae71`

---
### `x86_64-linux`

  ❌ 22 packages failed to build:

- crewai
- markitdown-mcp
- markitdown
- hindsight-api-slim
- adscan
- python313Packages.msticpy
- python314Packages.crewai
- python314Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.crewai
- python314Packages.msticpy
- python313Packages.streamlit-folium
- python314Packages.streamlit-folium
- python313Packages.markitdown
- python313Packages.tensorflow-datasets
- python313Packages.dm-sonnet
- python313Packages.clu
- python314Packages.mlcroissant
- python313Packages.daft
- python314Packages.daft
- alpaca
- convertx

  ✅ 73 packages built:

- overturemaps
- fittrackee
- exegol
- cai
- pandera
- aclpubcheck
- contact
- meshtastic
- cgt-calc
- pyspread
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.geoarrow-pyarrow
- python313Packages.alphashape
- python313Packages.bsuite
- python313Packages.odc-geo
- python313Packages.plotnine
- python313Packages.geodatasets
- python313Packages.folium
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.inequality
- python313Packages.lida
- python313Packages.osmnx
- python314Packages.alphashape
- python313Packages.momepy
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python313Packages.pyiceberg
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.layoutparser
- python314Packages.mapclassify
- python314Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.bsuite
- python314Packages.momepy
- python314Packages.odc-geo
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandas-stubs
- python314Packages.pandantic
- python314Packages.plotnine
- python314Packages.pyiceberg
- python314Packages.odc-loader
- python314Packages.pdfplumber
- python314Packages.storage3
- python313Packages.wktutils
- python314Packages.supabase
- python313Packages.pdfplumber
- python313Packages.layoutparser
- python314Packages.lida
- python313Packages.pandera
- python314Packages.wktutils
- python314Packages.pandera
- python313Packages.unstructured-inference
- tocpdf
- supercell-wx
- python313Packages.meshtastic
- python314Packages.unstructured-inference
- unstructured-api
- python314Packages.shimmy
- python313Packages.shimmy
- python314Packages.vmas
- python313Packages.vmas

---
### `aarch64-linux`

  ❌ 15 packages failed to build:

- crewai
- markitdown-mcp
- python313Packages.msticpy
- python314Packages.crewai
- python313Packages.streamlit-folium
- python313Packages.alphashape
- python314Packages.alphashape
- python314Packages.streamlit-folium
- python314Packages.msticpy
- python314Packages.mlcroissant
- python313Packages.mlcroissant
- python313Packages.crewai
- python314Packages.daft
- python313Packages.daft
- convertx

  ✅ 69 packages built:

- exegol
- overturemaps
- pandera
- fittrackee
- meshtastic
- contact
- cai
- aclpubcheck
- python313Packages.geodatasets
- python313Packages.mapclassify
- alpaca
- python313Packages.osmnx
- python313Packages.momepy
- python313Packages.inequality
- python313Packages.plotnine
- python313Packages.libpysal
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geopandas
- python313Packages.odc-geo
- python313Packages.bsuite
- python313Packages.wktutils
- python313Packages.geoparquet
- python313Packages.odc-loader
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python313Packages.odc-stac
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.meshtastic
- python313Packages.lida
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.lida
- python314Packages.momepy
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.plotnine
- python314Packages.pyiceberg
- python314Packages.layoutparser
- python314Packages.storage3
- python314Packages.pandera
- python314Packages.supabase
- python314Packages.bsuite
- python314Packages.wktutils
- tocpdf
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- supercell-wx
- python314Packages.odc-stac
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.pdfplumber
- python313Packages.layoutparser
- python313Packages.pandera
- python313Packages.meshtastic
- python314Packages.shimmy
- python313Packages.shimmy
- cgt-calc
- pyspread
- python313Packages.vmas
- python314Packages.vmas

---
### `aarch64-darwin`

  ❌ 14 packages failed to build:

- python313Packages.msticpy
- python313Packages.mlcroissant
- python314Packages.msticpy
- python314Packages.streamlit-folium
- python313Packages.streamlit-folium
- python314Packages.daft
- python314Packages.mlcroissant
- python313Packages.daft
- python314Packages.markitdown
- markitdown
- python313Packages.markitdown
- markitdown-mcp
- hindsight-api-slim
- unstructured-api

  ✅ 59 packages built:

- python313Packages.geopandas
- python313Packages.geodatasets
- python313Packages.geoparquet
- python313Packages.folium
- python313Packages.libpysal
- python313Packages.alphashape
- python313Packages.geoarrow-pyarrow
- python313Packages.mapclassify
- python313Packages.bsuite
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.pyiceberg
- python313Packages.inequality
- overturemaps
- python313Packages.storage3
- python313Packages.wktutils
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.momepy
- python314Packages.folium
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- exegol
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.geoarrow-pyarrow
- python314Packages.alphashape
- python313Packages.pandas-stubs
- python313Packages.supabase
- python313Packages.pandantic
- python314Packages.momepy
- python314Packages.osmnx
- python313Packages.pandera
- python314Packages.pandas-stubs
- python314Packages.layoutparser
- python314Packages.pdfplumber
- python314Packages.plotnine
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.pandera
- python314Packages.supabase
- python314Packages.pandantic
- python313Packages.pdfplumber
- python313Packages.layoutparser
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- pandera
- python314Packages.wktutils
- python314Packages.bsuite
- aclpubcheck
- tocpdf
- cgt-calc
- python313Packages.unstructured-inference
- python314Packages.unstructured-inference
- cai

---

python313Packages.alphashape
<pre>            list(vertex)) for i,vertex in enumerate(results.vertices)}
        for edge in list(results.faces):
&gt;          self.assertTrue(any([(
               vertex_map[e[0]],
               vertex_map[e[1]],
               vertex_map[e[2]]) in expected_faces \
                    for e in itertools.combinations(edge, r=len(edge))]))
E          AssertionError: False is not true

tests/test_alphashape.py:123: AssertionError
=============================== warnings summary ===============================
tests/test_alphashape.py: 222 warnings
  /nix/store/f1wlx31k8fzz071la6ymcdbwar3dldfv-python3.13-numpy-2.5.4/lib/python3.13/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 4.02s ============</pre>

python314Packages.alphashape
<pre>            list(vertex)) for i,vertex in enumerate(results.vertices)}
        for edge in list(results.faces):
&gt;          self.assertTrue(any([(
               vertex_map[e[0]],
               vertex_map[e[1]],
               vertex_map[e[2]]) in expected_faces \
                    for e in itertools.combinations(edge, r=len(edge))]))
E          AssertionError: False is not true

tests/test_alphashape.py:123: AssertionError
=============================== warnings summary ===============================
tests/test_alphashape.py: 222 warnings
  /nix/store/j0r9hfj1ii5prj6n527gjzbyxdrnvns7-python3.14-numpy-2.5.4/lib/python3.14/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 0.44s ============</pre>
