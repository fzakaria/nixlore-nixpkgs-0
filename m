From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cramjam: 2.10.0 -> 2.11.0.post1
Date: Sun, 27 Jul 2025 23:28:42 +0000
Message-ID: <428929.c3124791633@nixpkgs.nixlore.dev>
In-Reply-To: <428929@nixpkgs.nixlore.dev>
References: <428929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428929#issuecomment-3124791633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428929`
Commit: `5c2c14abfbd7a016fd95902f926575a5ada43b55`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- baserow
- baserow.dist

  :x: 6 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.bytewax
- python313Packages.bytewax.dist

  :white_check_mark: 280 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- authentik
- barman
- barman.dist
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
- gpt-cli
- gpt-cli.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- parsedmarc
- parsedmarc.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.bytewax
- python312Packages.bytewax.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.cohere
- python312Packages.cohere.dist
- python312Packages.confluent-kafka
- python312Packages.confluent-kafka.dist
- python312Packages.cramjam
- python312Packages.cramjam.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.fastavro
- python312Packages.fastavro.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.fastparquet
- python312Packages.fastparquet.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.flowlogs-reader
- python312Packages.flowlogs-reader.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.hdfs
- python312Packages.hdfs.dist
- python312Packages.intake
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.intake.dist
- python312Packages.kafka-python-ng
- python312Packages.kafka-python-ng.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.parquet
- python312Packages.parquet.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.pulsar-client
- python312Packages.pulsar-client.dist
- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python312Packages.pytest-kafka
- python312Packages.pytest-kafka.dist
- python312Packages.python-snappy
- python312Packages.python-snappy.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.confluent-kafka
- python313Packages.confluent-kafka.dist
- python313Packages.cramjam
- python313Packages.cramjam.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.fastavro
- python313Packages.fastavro.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.fastparquet
- python313Packages.fastparquet.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.flowlogs-reader
- python313Packages.flowlogs-reader.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.hdfs
- python313Packages.hdfs.dist
- python313Packages.intake
- python313Packages.intake-parquet
- python313Packages.intake-parquet.dist
- python313Packages.intake.dist
- python313Packages.kafka-python-ng
- python313Packages.kafka-python-ng.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.parquet
- python313Packages.parquet.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pytest-kafka
- python313Packages.pytest-kafka.dist
- python313Packages.python-snappy
- python313Packages.python-snappy.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vector
- python313Packages.vector.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/wrjxzrn8jdcvb3r6gj9i2gfhid61dss1-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/wrjxzrn8jdcvb3r6gj9i2gfhid61dss1-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/1yqkggqsv70zsyhvv0fb86in3902v2m5-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/1yqkggqsv70zsyhvv0fb86in3902v2m5-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python313Packages.bytewax
<pre>error: failed to run custom build command for `pyo3-ffi v0.21.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/pyo3-ffi-e0b472af2aa03c6b/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-env-changed=PYO3_CROSS
  cargo:rerun-if-env-changed=PYO3_CROSS_LIB_DIR
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_VERSION
  cargo:rerun-if-env-changed=PYO3_CROSS_PYTHON_IMPLEMENTATION
  cargo:rerun-if-env-changed=PYO3_PRINT_CONFIG
  cargo:rerun-if-env-changed=PYO3_USE_ABI3_FORWARD_COMPATIBILITY

  --- stderr
  error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
  = help: please check if an updated version of PyO3 is available. Current version: 0.21.1
  = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13" "cargo" "rustc" "--jobs" "12" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/Cargo.toml" "--release" "--lib" "--crate-type" "cdylib" "--" "-C" "strip=symbols"`</pre>
