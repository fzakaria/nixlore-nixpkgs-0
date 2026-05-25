From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vine: migrate to pyproject
Date: Mon, 25 May 2026 23:09:21 +0000
Message-ID: <524181.c4537868818@nixpkgs.nixlore.dev>
In-Reply-To: <524181@nixpkgs.nixlore.dev>
References: <524181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524181#issuecomment-4537868818
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524181`
Commit: [`45cd838be1fe8e97e12cfcbd4d5eacef8b3299d4`](https://github.com/NixOS/nixpkgs/commit/45cd838be1fe8e97e12cfcbd4d5eacef8b3299d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45cd838be1fe8e97e12cfcbd4d5eacef8b3299d4..pull/524181/head))
Merge: [`6720ee6c6da450dd5b76ffd5ca2382cd7fb266c3`](https://github.com/NixOS/nixpkgs/commit/6720ee6c6da450dd5b76ffd5ca2382cd7fb266c3)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/26418693808

---
### `x86_64-linux`

  :white_check_mark: 71 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mediagoblin
- paperless-ngx
- pretalx
- pretix
- python313Packages.amqp
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python313Packages.vine
- python314Packages.amqp
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.vine
- swh
- weblate

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pretalx

  :white_check_mark: 70 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mediagoblin
- paperless-ngx
- pretix
- python313Packages.amqp
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python313Packages.vine
- python314Packages.amqp
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.vine
- swh
- weblate

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.django-lasuite
- python314Packages.django-lasuite

  :white_check_mark: 54 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- mediagoblin
- paperless-ngx
- python313Packages.amqp
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python313Packages.vine
- python314Packages.amqp
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.vine
- swh

---

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-10153-3420955056/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-10153-3420955056/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 14.08s ==================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-10153-3420955076/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-10153-3420955076/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 17.05s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.django-lasuite
- python314Packages.django-lasuite

  :white_check_mark: 61 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide-govplan
- mediagoblin
- paperless-ngx
- python313Packages.amqp
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python313Packages.vine
- python314Packages.amqp
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.vine
- swh

---

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-18022-3437657283/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-18022-3437657283/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 3.79s ===================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-18022-3437657305/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-18022-3437657305/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 3.10s ===================</pre>
