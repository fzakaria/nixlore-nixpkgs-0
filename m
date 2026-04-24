From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.26.0 -> 2.27.0
Date: Fri, 24 Apr 2026 03:43:29 +0000
Message-ID: <511671.c4310454393@nixpkgs.nixlore.dev>
In-Reply-To: <511671@nixpkgs.nixlore.dev>
References: <511671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511671#issuecomment-4310454393
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511671`
Commit: `6d6931168a6e0f32dc618c2231efa6ff4a9c7945`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- dvc-with-remotes
- dvc-with-remotes.dist
- inventree
- inventree.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist

  :white_check_mark: 117 packages built:

- dvc (python313Packages.dvc)
- dvc.dist (python313Packages.dvc.dist)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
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
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-firestore
- python313Packages.google-cloud-firestore.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-batches.dist
- python314Packages.celery-redbeat
- python314Packages.celery-redbeat.dist
- python314Packages.celery-singleton
- python314Packages.celery-singleton.dist
- python314Packages.celery.dist
- python314Packages.django-celery-beat
- python314Packages.django-celery-beat.dist
- python314Packages.django-celery-email
- python314Packages.django-celery-email.dist
- python314Packages.django-celery-results
- python314Packages.django-celery-results.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-google-analytics-app
- python314Packages.django-google-analytics-app.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist
- python314Packages.django-lasuite
- python314Packages.django-lasuite.dist
- python314Packages.django-raster
- python314Packages.django-raster.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
- python314Packages.djmail
- python314Packages.djmail.dist
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-hdfs.dist
- python314Packages.dvc-task
- python314Packages.dvc-task.dist
- python314Packages.dvc.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.firebase-admin
- python314Packages.firebase-admin.dist
- python314Packages.flower
- python314Packages.flower.dist
- python314Packages.google-cloud-firestore
- python314Packages.google-cloud-firestore.dist
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.opentelemetry-instrumentation-celery.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.tenant-schemas-celery
- python314Packages.tenant-schemas-celery.dist
- swh
- weblate
- weblate.dist
- weblate.static

---
### `aarch64-linux`

  :x: 60 packages failed to build:

- dvc-with-remotes
- dvc-with-remotes.dist
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-batches.dist
- python314Packages.celery-redbeat
- python314Packages.celery-redbeat.dist
- python314Packages.celery-singleton
- python314Packages.celery-singleton.dist
- python314Packages.celery.dist
- python314Packages.django-celery-beat
- python314Packages.django-celery-beat.dist
- python314Packages.django-celery-email
- python314Packages.django-celery-email.dist
- python314Packages.django-celery-results
- python314Packages.django-celery-results.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-google-analytics-app
- python314Packages.django-google-analytics-app.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist
- python314Packages.django-lasuite
- python314Packages.django-lasuite.dist
- python314Packages.django-raster
- python314Packages.django-raster.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
- python314Packages.djmail
- python314Packages.djmail.dist
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-hdfs.dist
- python314Packages.dvc-task
- python314Packages.dvc-task.dist
- python314Packages.dvc.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.flower
- python314Packages.flower.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.opentelemetry-instrumentation-celery.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.tenant-schemas-celery
- python314Packages.tenant-schemas-celery.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 69 packages built:

- dvc (python313Packages.dvc)
- dvc.dist (python313Packages.dvc.dist)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- inventree
- inventree.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
- pretix
- pretix.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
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
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-firestore
- python313Packages.google-cloud-firestore.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.firebase-admin
- python314Packages.firebase-admin.dist
- python314Packages.google-cloud-firestore
- python314Packages.google-cloud-firestore.dist
- swh

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- dvc-with-remotes
- dvc-with-remotes.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python314Packages.django-lasuite
- python314Packages.django-lasuite.dist

  :white_check_mark: 93 packages built:

- dvc (python313Packages.dvc)
- dvc.dist (python313Packages.dvc.dist)
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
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
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-firestore
- python313Packages.google-cloud-firestore.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-batches.dist
- python314Packages.celery-redbeat
- python314Packages.celery-redbeat.dist
- python314Packages.celery-singleton
- python314Packages.celery-singleton.dist
- python314Packages.celery.dist
- python314Packages.django-celery-beat
- python314Packages.django-celery-beat.dist
- python314Packages.django-celery-email
- python314Packages.django-celery-email.dist
- python314Packages.django-celery-results
- python314Packages.django-celery-results.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-google-analytics-app
- python314Packages.django-google-analytics-app.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist
- python314Packages.django-raster
- python314Packages.django-raster.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
- python314Packages.djmail
- python314Packages.djmail.dist
- python314Packages.dvc
- python314Packages.dvc-task
- python314Packages.dvc-task.dist
- python314Packages.dvc.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.firebase-admin
- python314Packages.firebase-admin.dist
- python314Packages.flower
- python314Packages.flower.dist
- python314Packages.google-cloud-firestore
- python314Packages.google-cloud-firestore.dist
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.opentelemetry-instrumentation-celery.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.tenant-schemas-celery
- python314Packages.tenant-schemas-celery.dist
- swh

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- dvc-with-remotes
- dvc-with-remotes.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.django-lasuite
- python314Packages.django-lasuite.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist

  :white_check_mark: 97 packages built:

- dvc (python313Packages.dvc)
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- mediagoblin
- mediagoblin.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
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
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-firestore
- python313Packages.google-cloud-firestore.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-batches.dist
- python314Packages.celery-redbeat
- python314Packages.celery-redbeat.dist
- python314Packages.celery-singleton
- python314Packages.celery-singleton.dist
- python314Packages.celery.dist
- python314Packages.django-celery-beat
- python314Packages.django-celery-beat.dist
- python314Packages.django-celery-email
- python314Packages.django-celery-email.dist
- python314Packages.django-celery-results
- python314Packages.django-celery-results.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-google-analytics-app
- python314Packages.django-google-analytics-app.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist
- python314Packages.django-raster
- python314Packages.django-raster.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
- python314Packages.djmail
- python314Packages.djmail.dist
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-hdfs.dist
- python314Packages.dvc-task
- python314Packages.dvc-task.dist
- python314Packages.dvc.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.firebase-admin
- python314Packages.firebase-admin.dist
- python314Packages.flower
- python314Packages.flower.dist
- python314Packages.google-cloud-firestore
- python314Packages.google-cloud-firestore.dist
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.opentelemetry-instrumentation-celery.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.tenant-schemas-celery
- python314Packages.tenant-schemas-celery.dist
- swh

---

Error logs: `x86_64-linux`

inventree
<pre>Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

---

Error logs: `aarch64-linux`

python314Packages.celery
<pre>  Traceback (most recent call last):
    File &quot;/build/source/celery/app/trace.py&quot;, line 494, in trace_task
      raise InvalidTaskError(
          &#x27;Task keyword arguments is not a mapping&#x27;)
  celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping

    warn(RuntimeWarning(

t/unit/worker/test_worker.py: 15 warnings
  /nix/store/4b1zxpzpyddyql5ahxs12flhnzvaabw5-python3.14-billiard-4.2.4/lib/python3.14/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=770) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

t/unit/concurrency/test_prefork.py: 321 warnings
  /nix/store/4b1zxpzpyddyql5ahxs12flhnzvaabw5-python3.14-billiard-4.2.4/lib/python3.14/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=730) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_mark_as_failure - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
= 1 failed, 3226 passed, 31 skipped, 3 xfailed, 404 warnings in 207.49s (0:03:27) =</pre>

---

Error logs: `x86_64-darwin`

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/var/nix/builds/nix-20098-3560607944/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/var/nix/builds/nix-20098-3560607944/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 2.77s ===================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/var/nix/builds/nix-4157-1987815402/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/var/nix/builds/nix-4157-1987815402/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 5.68s ===================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/var/nix/builds/nix-20175-2477202444/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/var/nix/builds/nix-20175-2477202444/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 1.52s ===================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/var/nix/builds/nix-2766-2010188622/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/var/nix/builds/nix-2766-2010188622/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 2.12s ===================</pre>
