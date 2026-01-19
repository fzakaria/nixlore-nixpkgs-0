From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beartype: 0.21.0 -> 0.22.9
Date: Mon, 19 Jan 2026 19:51:23 +0000
Message-ID: <481705.c3769895569@nixpkgs.nixlore.dev>
In-Reply-To: <481705@nixpkgs.nixlore.dev>
References: <481705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481705#issuecomment-3769895569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481705`
Commit: `772c99b635de1053ca01201991f20c20275d0759`

---
### `x86_64-linux`

  :x: 44 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python314Packages.apache-beam
- python314Packages.apache-beam.dist
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.coredis
- python314Packages.coredis.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist
- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.limits
- python314Packages.limits.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- python314Packages.slowapi
- python314Packages.slowapi.dist
- python314Packages.spdx-tools
- python314Packages.spdx-tools.dist

  :white_check_mark: 113 packages built:

- apache-airflow
- apache-airflow.dist
- calibre-web
- calibre-web.dist
- checkov
- checkov.dist
- dnsrecon
- dnsrecon.dist
- fittrackee
- fittrackee.dist
- frigate
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- irrd
- irrd.dist
- ki
- ki.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.beartype
- python313Packages.beartype.dist
- python313Packages.brainflow
- python313Packages.brainflow.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.corallium
- python313Packages.corallium.dist
- python313Packages.coredis
- python313Packages.coredis.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.nptyping
- python313Packages.nptyping.dist
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.optype
- python313Packages.optype.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.py-key-value-shared
- python313Packages.py-key-value-shared.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.scipy-stubs
- python313Packages.scipy-stubs.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python314Packages.beartype
- python314Packages.beartype.dist
- python314Packages.brainflow
- python314Packages.brainflow.dist
- python314Packages.corallium
- python314Packages.corallium.dist
- python314Packages.equinox
- python314Packages.equinox.dist
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.nptyping
- python314Packages.nptyping.dist
- python314Packages.optimistix
- python314Packages.optimistix.dist
- python314Packages.optype
- python314Packages.optype.dist
- python314Packages.paramax
- python314Packages.paramax.dist
- python314Packages.pocket-tts
- python314Packages.pocket-tts.dist
- python314Packages.py-key-value-shared
- python314Packages.py-key-value-shared.dist
- python314Packages.rotary-embedding-torch
- python314Packages.rotary-embedding-torch.dist
- python314Packages.scipy-stubs
- python314Packages.scipy-stubs.dist
- strictdoc
- strictdoc.dist
- theharvester
- theharvester.dist
- tts
- tts.dist

---

Error logs: `x86_64-linux`

python313Packages.fastmcp
<pre>tests/client/test_openapi.py:184
  /build/source/tests/client/test_openapi.py:184: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=2, delay=1)

tests/test_mcp_config.py:639
  /build/source/tests/test_mcp_config.py:639: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/deprecated/test_exclude_args.py::test_tool_exclude_args_in_tool_manager
tests/deprecated/test_exclude_args.py::test_tool_exclude_args_without_default_value_raises_error
tests/deprecated/test_exclude_args.py::test_add_tool_method_exclude_args
tests/deprecated/test_exclude_args.py::test_tool_functionality_with_exclude_args
tests/deprecated/test_exclude_args.py::test_exclude_args_with_non_serializable_type
  /nix/store/gw0j23wz2my4bpxnklb4vpvbrva2nh85-python3.13-fastmcp-2.14.3/lib/python3.13/site-packages/fastmcp/tools/tool.py:212: DeprecationWarning: The `exclude_args` parameter is deprecated as of FastMCP 2.14. Use dependency injection with `Depends()` instead for better lifecycle management. See https://gofastmcp.com/servers/dependencies for examples.
    return FunctionTool.from_function(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/openapi/test_comprehensive.py::TestOpenAPIComprehensive::test_server_performance_no_latency - assert 0.18966174125671387 &lt; 0.1
= 1 failed, 3147 passed, 60 deselected, 13 xfailed, 1 xpassed, 8 warnings in 1347.50s (0:22:27) =</pre>

python313Packages.numpyro
<pre>FAILED test/test_distributions.py::test_log_prob[False-prepend_shape2-LowRankMultivariateNormal-_lowrank_mvn_to_scipy-params99]
FAILED test/infer/test_infer_util.py::test_init_to_valid[init_strategy1]
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape1-Pareto-&lt;lambda&gt;-params103]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape0-GaussianCopulaBeta-None-params36]
FAILED test/test_distributions.py::test_cdf_and_icdf[_GaussianMixture-None-params148]
FAILED test/test_distributions.py::test_beta_binomial_log_prob[shape1-10]
FAILED test/test_distributions.py::test_mean_var[GaussianCopulaBeta-None-params36]
FAILED test/test_distributions.py::test_jit_log_likelihood[Gamma-&lt;lambda&gt;-params30]
FAILED test/test_nn.py::test_block_neural_arn[batch_shape0-None-hidden_factors0-5]
FAILED test/test_flows.py::test_flows[batch_shape2-InverseAutoregressiveTransform-&lt;lambda&gt;-7]
FAILED test/test_distributions.py::test_log_prob[False-prepend_shape0-Wishart-_wishart_to_scipy-params134]
FAILED test/test_distributions.py::test_log_prob[False-prepend_shape0-LKJ-None-params61]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape0-VonMises-&lt;lambda&gt;-params216]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape0-WishartCholesky-None-params142]
FAILED test/test_distributions.py::test_mean_var[GaussianCopulaBeta-None-params38]
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape2-GaussianRandomWalk-None-params33]
FAILED test/test_distributions.py::test_mean_var[Levy-&lt;lambda&gt;-params157]
FAILED test/infer/test_mcmc.py::test_compile_warmup_run[False-parallel-1]
= 26 failed, 7807 passed, 1717 skipped, 49 xfailed, 1 xpassed, 542 warnings in 6210.89s (1:43:30) =</pre>

python314Packages.spdx-tools
<pre>package2.files_analyzed not converted: missing conversion rule https://github.com/spdx/spdx-3-model/issues/84
package2.verification_code not converted: missing implementation of IntegrityMethod, https://github.com/spdx/spdx-3-model/issues/85
package2.license_info_from_files, package2.license_comment not converted: missing conversion rule and missing definition of license profile
file.file_type not converted: missing conversion rule different cardinalities, https://github.com/spdx/spdx-3-model/issues/82
file.notice, file.contributors, file.license_info_in_file, file.license_comment not converted: missing conversion rule missing definition for license profile
snippet.file_spdx_id not converted: missing conversion rule https://github.com/spdx/spdx-3-model/issues/130
snippet.license_info_in_snippet, snippet.license_comment, not converted: missing conversion rule missing definitions for license profile
=============================== warnings summary ===============================
tests/spdx/jsonschema/test_converter.py:16
  /build/source/tests/spdx/jsonschema/test_converter.py:16: PytestCollectionWarning: cannot collect test class &#x27;TestPropertyType&#x27; because it has a __new__ constructor (from: tests/spdx/jsonschema/test_converter.py)
    class TestPropertyType(JsonProperty):

tests/spdx/jsonschema/test_converter.py:21
  /build/source/tests/spdx/jsonschema/test_converter.py:21: PytestCollectionWarning: cannot collect test class &#x27;TestDataModelType&#x27; because it has a __init__ constructor (from: tests/spdx/jsonschema/test_converter.py)
    @dataclass_with_properties

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/spdx3/bump/test_spdx_document_bump.py::test_bump_spdx_document - AttributeError: &#x27;Relationship&#x27; object has no attribute &#x27;__annotations__&#x27;. D...
===== 1 failed, 1019 passed, 3 skipped, 5 deselected, 2 warnings in 27.04s =====</pre>
