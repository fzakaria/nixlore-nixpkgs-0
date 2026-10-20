From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cramjam: 2.13.0 -> 2.14.0
Date: Tue, 20 Oct 2026 21:01:51 +0000
Message-ID: <575888.c6301403849@nixpkgs.nixlore.dev>
In-Reply-To: <575888@nixpkgs.nixlore.dev>
References: <575888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575888#issuecomment-6301403849
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575888`
Commit: `c1b2af4da7d4470d4e0338bc82d249de84975ee7`

---
### `x86_64-linux`

  ❌ 17 packages failed to build:

- froide
- newelle
- python313Packages.django-raster
- froide-govplan
- python313Packages.intake
- python313Packages.pulsar-client
- python314Packages.django-raster
- python314Packages.intake
- python314Packages.pulsar-client
- python314Packages.swh-export
- tocpdf
- swh
- python313Packages.swh-export
- convertx
- alpaca
- weblate
- open-webui

  ✅ 197 packages built:

- hashcat
- gpt-cli
- aclpubcheck
- parsedmarc
- phonemizer
- meshtastic
- markitdown
- dvc
- crewai
- dvc-with-remotes
- lasuite-meet
- lacus
- python313Packages.acquire
- pretix
- pretalx
- adscan
- python313Packages.coffea
- python313Packages.cramjam
- markitdown-mcp
- python313Packages.csvw
- contact
- python313Packages.dissect-cobaltstrike
- aider-chat-full
- inventree
- python313Packages.django-celery-beat
- python313Packages.apache-beam
- python313Packages.celery-batches
- python313Packages.celery
- python313Packages.cohere
- python313Packages.django-lasuite
- python313Packages.celery-redbeat
- python313Packages.django-structlog
- python313Packages.django-filingcabinet
- python313Packages.dvc-task
- python313Packages.celery-singleton
- python313Packages.fastavro
- python313Packages.django-google-analytics-app
- python313Packages.fastparquet
- python313Packages.flow-record
- python313Packages.flower
- barman
- python313Packages.flowlogs-reader
- python313Packages.dvc
- python313Packages.intake-parquet
- python313Packages.kafka-python
- python313Packages.dvclive
- python313Packages.kombu
- python313Packages.dvc-hdfs
- python313Packages.confluent-kafka
- python313Packages.hdfs
- python313Packages.dissect
- python313Packages.djmail
- python313Packages.lacuscore
- python313Packages.llmx
- python313Packages.dissect-target
- python313Packages.frictionless
- python313Packages.misaki
- python313Packages.markitdown
- python313Packages.llm-command-r
- python313Packages.mmcv
- python313Packages.mplhep
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.parquet
- python313Packages.layoutparser
- python313Packages.pdfplumber
- lasuite-docs
- python313Packages.phonemizer
- python313Packages.django-celery-results
- python313Packages.django-celery-email
- python313Packages.parsedmarc
- python313Packages.pytest-celery
- python313Packages.python-snappy
- python313Packages.segments
- python313Packages.manifest-ml
- python313Packages.storage3
- exegol
- pandera
- python313Packages.supabase
- python313Packages.speechrecognition
- python313Packages.langchain-huggingface
- python313Packages.sentence-transformers
- mediagoblin
- python313Packages.swh-storage
- python313Packages.swh-journal
- python313Packages.tenant-schemas-celery
- python313Packages.swh-scheduler
- python313Packages.uproot
- python313Packages.llm-sentence-transformers
- python313Packages.crewai
- python314Packages.celery
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.celery-batches
- python314Packages.cohere
- python314Packages.confluent-kafka
- python314Packages.cramjam
- python313Packages.tensorflow-datasets
- python314Packages.coffea
- python313Packages.unstructured-inference
- python314Packages.csvw
- python313Packages.daft
- python314Packages.crewai
- python314Packages.dissect-cobaltstrike
- python314Packages.django-celery-results
- python313Packages.clu
- python313Packages.pyiceberg
- python313Packages.mlcroissant
- python314Packages.django-google-analytics-app
- python314Packages.djmail
- python314Packages.django-celery-beat
- python313Packages.syne-tune
- python314Packages.django-celery-email
- python313Packages.meshtastic
- python314Packages.fastavro
- python314Packages.fastparquet
- python314Packages.flow-record
- python314Packages.flowlogs-reader
- python314Packages.frictionless
- python314Packages.hdfs
- python313Packages.pypasser
- python314Packages.intake-parquet
- python314Packages.apache-beam
- python314Packages.kafka-python
- python314Packages.kombu
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.dvc
- python314Packages.dvc-task
- python314Packages.lida
- python314Packages.llm-command-r
- python314Packages.llmx
- python314Packages.flower
- python314Packages.layoutparser
- python314Packages.manifest-ml
- python314Packages.llm-sentence-transformers
- python314Packages.daft
- python314Packages.misaki
- python314Packages.meshtastic
- python314Packages.django-lasuite
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.mplhep
- python313Packages.dm-sonnet
- python314Packages.pandas-stubs
- python314Packages.parquet
- python314Packages.langchain-huggingface
- python314Packages.pdfplumber
- python314Packages.phonemizer
- python314Packages.mlcroissant
- python313Packages.mmengine
- python314Packages.pyiceberg
- python314Packages.pypasser
- python314Packages.pins
- python314Packages.segments
- python314Packages.python-snappy
- python314Packages.sentence-transformers
- python314Packages.storage3
- lasuite-drive
- python314Packages.supabase
- python314Packages.pytest-celery
- python314Packages.speechrecognition
- python314Packages.parsedmarc
- python314Packages.django-structlog
- python314Packages.swh-journal
- python314Packages.swh-scheduler
- python314Packages.mmengine
- python314Packages.uproot
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
- python314Packages.mmcv
- python314Packages.unstructured-inference
- python314Packages.lacuscore
- python313Packages.kokoro
- python314Packages.markitdown
- python314Packages.pandantic
- wifite2
- python313Packages.pins
- python313Packages.svgdigitizer
- python314Packages.pandera
- python314Packages.tami4edgeapi
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.svgdigitizer
- python314Packages.kokoro
- python313Packages.lida
- paperless-ngx
- python314Packages.django-filingcabinet
- unstructured-api
- tests.home-assistant-components.tami4
- vectorcode
- aider-chat-with-help
- vimPlugins.vectorcode-nvim
- python313Packages.tami4edgeapi
- python313Packages.llama-index-embeddings-huggingface

---

Error logs: `x86_64-linux`

newelle
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/hqvyg6al7j4pfnfq50s2l54djvd349js-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/hqvyg6al7j4pfnfq50s2l54djvd349js-newelle-1.5.0
checking for references to /build/ in /nix/store/hqvyg6al7j4pfnfq50s2l54djvd349js-newelle-1.5.0...
patching script interpreter paths in /nix/store/hqvyg6al7j4pfnfq50s2l54djvd349js-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/hqvyg6al7j4pfnfq50s2l54djvd349js-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/hqvyg6al7j4pfnfq50s2l54djvd349js-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/9qh7i54hk78czcdvxwd78q4i1idc9mc3-ffmpeg-9.0.2-bin/bin</pre>

python313Packages.pulsar-client
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/test/test_support.py&quot;, line 874, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/test/test_support.py&quot;, line 862, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 3.022s

FAILED (failures=14, errors=4, skipped=2)</pre>

python314Packages.pulsar-client
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/test/test_support.py&quot;, line 897, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/test/test_support.py&quot;, line 885, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 3.156s

FAILED (failures=12, errors=4, skipped=2)</pre>

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5
checking for references to /build/ in /nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5...
patching script interpreter paths in /nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5
/nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/ygg3dk1rlwa5r7bkd2bbhf8fh03v1iax-alpaca-9.2.5/bin/alpaca&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/md39cbfcxl0p8mzm2hi91bkv53fkjs2s-ollama-0.40.4/bin</pre>

weblate
<pre>------------------------------------------------------------------------
cysignals failed to execute cysignals-CSI: No such file or directory
------------------------------------------------------------------------
Unhandled SIGSEGV: A segmentation fault occurred.
This probably occurred because a *compiled* module has a bug
in it and is not properly wrapped with sig_on(), sig_off().
Python will now terminate.
------------------------------------------------------------------------
2026-10-20 20:51:19.094 UTC [3832] LOG:  unexpected EOF on client connection with an open transaction
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 271:  3796 Segmentation fault         (core dumped) /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 manage.py migrate --noinput
stopping postgresql
waiting for server to shut down....2026-10-20 20:51:19.097 UTC [3783] LOG:  received fast shutdown request
2026-10-20 20:51:19.097 UTC [3783] LOG:  aborting any active transactions
2026-10-20 20:51:19.098 UTC [3783] LOG:  background worker &quot;logical replication launcher&quot; (PID 3792) exited with exit code 1
2026-10-20 20:51:19.098 UTC [3787] LOG:  shutting down
2026-10-20 20:51:19.099 UTC [3787] LOG:  checkpoint starting: shutdown immediate
2026-10-20 20:51:19.228 UTC [3787] LOG:  checkpoint complete: wrote 1337 buffers (8.2%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.008 s, sync=0.120 s, total=0.130 s; sync files=919, longest=0.001 s, average=0.001 s; distance=8617 kB, estimate=8617 kB; lsn=0/1FD01A0, redo lsn=0/1FD01A0
2026-10-20 20:51:19.237 UTC [3783] LOG:  database system is shut down
 done
server stopped</pre>

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/z104wxsawk5w9j5bqf7gv25lws32vlw3-open-webui-0.12.3/lib /nix/store/z104wxsawk5w9j5bqf7gv25lws32vlw3-open-webui-0.12.3/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/z104wxsawk5w9j5bqf7gv25lws32vlw3-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
