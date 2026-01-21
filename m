From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.ibis-framework: fix build
Date: Wed, 21 Jan 2026 21:48:35 +0000
Message-ID: <482301.c3781318240@nixpkgs.nixlore.dev>
In-Reply-To: <482301@nixpkgs.nixlore.dev>
References: <482301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482301#issuecomment-3781318240
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482301`
Commit: [`5c34d6293b7da6bb1c79847b07fe631de2ed784c`](https://github.com/NixOS/nixpkgs/commit/5c34d6293b7da6bb1c79847b07fe631de2ed784c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c34d6293b7da6bb1c79847b07fe631de2ed784c..pull/482301/head))
Merge: [`a304b0423a4eb71b6586795e5730cff54914da50`](https://github.com/NixOS/nixpkgs/commit/a304b0423a4eb71b6586795e5730cff54914da50)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21224661982

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist

  :white_check_mark: 142 packages built:

- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wandb
- python314Packages.wandb.dist

---

Error logs: `x86_64-linux`

python314Packages.arviz-plots
<pre>    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    kind=&#x27;kde&#x27;,
    compact=False,
    combined=False,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.145.1&#x27;, b&#x27;AABBAAAA&#x27;) as a decorator on your test case
FAILED tests/test_hypothesis_plots.py::test_plot_trace_dist - hypothesis.errors.FlakyFailure: Inconsistent results from replaying a test case!
  last: VALID from None
  this: INTERESTING from DeadlineExceeded at /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/core.py:1028 (2 sub-exceptions)
============ 4 failed, 608 passed, 4 skipped in 1122.35s (0:18:42) =============</pre>

python314Packages.reflex
<pre>
tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1912: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 44e17332-4...
=== 1 failed, 3507 passed, 17 skipped, 31 deselected, 76 warnings in 38.96s ====</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist

  :white_check_mark: 132 packages built:

- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wandb
- python314Packages.wandb.dist

---

Error logs: `aarch64-linux`

python314Packages.igraph
<pre>                if g.ecount() == 0:
                    with self.assertWarns(RuntimeWarning, msg=&quot;The graph has no edges&quot;):
                        sc = g.hub_score()
                elif not g.is_directed():
                    with self.assertWarns(RuntimeWarning, msg=&quot;Hub and authority scores requested for undirected graph&quot;):
                        sc = g.hub_score()
                else:
                    sc = g.hub_score()
            except Exception as ex:
&gt;               self.assertTrue(
                    False,
                    msg=&quot;Hub score calculation threw exception for graph #%d: %s&quot;
                    % (idx, ex),
                )
E               AssertionError: False is not true : Hub score calculation threw exception for graph #215: Error at src/linalg/arpack.c:1025: No shifts could be applied during a cycle of the Implicitly restarted Arnoldi iteration. One possibility is to increase the size of NCV relative to NEV. -- ARPACK error

tests/test_atlas.py:112: AssertionError
=========================== short test summary info ============================
FAILED tests/test_atlas.py::GraphAtlasTests::testHubScore - AssertionError: False is not true : Hub score calculation threw exception f...
=========== 1 failed, 508 passed, 12 skipped, 4 deselected in 18.93s ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 138 packages failed to build:

- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.skrl
- python314Packages.skrl.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wandb
- python314Packages.wandb.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

  :white_check_mark: 124 packages built:

- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skrl
- python314Packages.skrl.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wandb
- python314Packages.wandb.dist

---

Error logs: `aarch64-darwin`

python314Packages.arviz-plots
<pre>    │       Data variables:
    │           mu         (ci_bound) float64 16B 0.4389 1.671
    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={&#x27;xlabel_trace&#x27;: {&#x27;color&#x27;: &#x27;red&#x27;}},
    compact=True,
    combined=False,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.145.1&#x27;, b&#x27;AAFBAkEDAAEA&#x27;) as a decorator on your test case
============= 3 failed, 609 passed, 4 skipped in 839.04s (0:13:59) =============</pre>

python314Packages.gradio
<pre>62: 0x100565608 v8::internal::Execution::TryRunMicrotasks(v8::internal::Isolate*, v8::internal::MicrotaskQueue*) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
63: 0x10059affc v8::internal::MicrotaskQueue::RunMicrotasks(v8::internal::Isolate*) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
64: 0x10059b9f4 v8::internal::MicrotaskQueue::PerformCheckpoint(v8::Isolate*) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
65: 0x10008c34c node::InternalCallbackScope::Close() [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
66: 0x10008bbfc node::CallbackScope::~CallbackScope() [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
67: 0x100146564 (anonymous namespace)::uvimpl::Work::AfterThreadPoolWork(int) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
68: 0x100146a9c node::ThreadPoolWork::ScheduleWork()::&#x27;lambda&#x27;(uv_work_s*, int)::operator()(uv_work_s*, int) const [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
69: 0x100146924 node::ThreadPoolWork::ScheduleWork()::&#x27;lambda&#x27;(uv_work_s*, int)::__invoke(uv_work_s*, int) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
70: 0x10407d6dc uv__work_done [/nix/store/xvch8qavzah5gb20fay2wyaz7xzn9ayz-libuv-1.51.0/lib/libuv.1.dylib]
71: 0x104081c6c uv__async_io [/nix/store/xvch8qavzah5gb20fay2wyaz7xzn9ayz-libuv-1.51.0/lib/libuv.1.dylib]
72: 0x1040977e8 uv__io_poll [/nix/store/xvch8qavzah5gb20fay2wyaz7xzn9ayz-libuv-1.51.0/lib/libuv.1.dylib]
73: 0x1040823c8 uv_run [/nix/store/xvch8qavzah5gb20fay2wyaz7xzn9ayz-libuv-1.51.0/lib/libuv.1.dylib]
74: 0x10008d09c node::SpinEventLoopInternal(node::Environment*) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
75: 0x1001e28e8 node::NodeMainInstance::Run() [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
76: 0x10014017c node::Start(int, char**) [/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node]
77: 0x186d92b98 start [/usr/lib/dyld]
/nix/build/nix-5875-1609892210/source/js/spa:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @self/spa@1.0.2 build: `vite build --mode production --emptyOutDir --emptyOutDir`
Command failed with signal &quot;SIGABRT&quot;
 ELIFECYCLE  Command failed with exit code 134.</pre>

python314Packages.reflex
<pre>
tests/units/test_attribute_access_type.py: 10 warnings
  /nix/build/nix-5875-1609892243/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /nix/build/nix-5875-1609892243/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /nix/build/nix-5875-1609892243/source/reflex/state.py:1912: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token cd68f935-c...
=== 1 failed, 3507 passed, 17 skipped, 31 deselected, 76 warnings in 21.85s ====</pre>

python314Packages.skops
<pre>=============================== warnings summary ===============================
skops/io/tests/test_visualize.py::TestVisualizeTree::test_print_pipeline
skops/io/tests/test_visualize.py::TestVisualizeTree::test_unsafe_nodes
skops/io/tests/test_visualize.py::TestVisualizeTree::test_all_nodes_trusted
  /nix/store/nwscd2xc0c061fhchlnyxy8r2bzwx3hc-python3.14-scikit-learn-1.7.2/lib/python3.14/site-packages/sklearn/linear_model/_sag.py:348: ConvergenceWarning: The max_iter was reached which means the coef_ did not converge
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_to_existing_section - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_alt_text - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestCardSaveWithPlots::test_copy_plots - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
= 10 failed, 234 passed, 67 skipped, 6 deselected, 2 xfailed, 3 warnings in 20.92s =</pre>
