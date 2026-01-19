From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beartype: 0.21.0 -> 0.22.9
Date: Mon, 19 Jan 2026 21:12:48 +0000
Message-ID: <481705.c3770133496@nixpkgs.nixlore.dev>
In-Reply-To: <481705@nixpkgs.nixlore.dev>
References: <481705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481705#issuecomment-3770133496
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

  :x: 24 packages failed to build:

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

  :white_check_mark: 133 packages built:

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
- mcp-nixos
- mcp-nixos.dist
- octoprint
- octoprint.dist
- oterm
- oterm.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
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
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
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
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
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
- python313Packages.pymc
- python313Packages.pymc.dist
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

python314Packages.apache-beam
<pre>-  &#x27;ref_Coder_GlobalWindowCoder_2&#x27;]
?                                 ^

+  &#x27;ref_Coder_GlobalWindowCoder_2&#x27;,
?                                 ^

+  &#x27;ref_Coder_VersionedCoder_v269_3&#x27;]
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_inferred_bad_kv_type - AssertionError: TypeCheckError not raised
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_mean_globally_pipeline_checking_satisfied - AssertionError: &lt;class &#x27;float&#x27;&gt; != Any
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_mean_globally_runtime_checking_satisfied - AssertionError: &lt;class &#x27;float&#x27;&gt; != Any
FAILED apache_beam/transforms/core_test.py::FlatMapTest::test_typecheck_with_default - AttributeError: &#x27;int&#x27; object has no attribute &#x27;upper&#x27; [while running &#x27;Map(&lt;lambda at core_test.py:546&gt;)&#x27;]
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_pardo_type_inference - AssertionError: &lt;class &#x27;int&#x27;&gt; != Any
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_pipeline_inference - AssertionError: Tuple[&lt;class &#x27;str&#x27;&gt;, &lt;class &#x27;int&#x27;&gt;] != Any
FAILED apache_beam/transforms/ptransform_test.py::SelectTest::test_type_inference - AssertionError: Any != &lt;class &#x27;str&#x27;&gt;
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_combine_properly_pipeline_type_checks_using_decorator - AssertionError: &lt;class &#x27;int&#x27;&gt; != Any
FAILED apache_beam/transforms/ptransform_test.py::PTransformTypeCheckTestCase::test_combine_properly_pipeline_type_checks_without_decorator - AssertionError: Tuple[&lt;class &#x27;str&#x27;&gt;, Any] != Tuple[Any, Any]
FAILED apache_beam/transforms/util_test.py::CoGroupByKeyTest::test_co_group_by_key_on_unpickled - RuntimeError: NotImplementedError [while running &#x27;WithKeys(&lt;lambda at...y:232&gt;)/Map(&lt;lambda at util.py:1193&gt;)&#x27;]
FAILED apache_beam/typehints/native_type_compatibility_test.py::NativeTypeCompatibilityTest::test_convert_bare_types_fail - TypeError: object of type &#x27;member_descriptor&#x27; has no len()
FAILED apache_beam/typehints/native_type_compatibility_test.py::NativeTypeCompatibilityTest::test_forward_reference - TypeError: Parameter to List hint must be a non-sequence, a type, or a TypeConstraint. ForwardRef(&#x27;int&#x27;) is an instance of ForwardRef.
=== 21 failed, 5119 passed, 1176 skipped, 4407 warnings in 440.44s (0:07:20) ===</pre>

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
===== 1 failed, 1019 passed, 3 skipped, 5 deselected, 2 warnings in 11.58s =====</pre>
