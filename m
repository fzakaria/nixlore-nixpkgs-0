From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.16.2 -> 5.17
Date: Fri, 17 Apr 2026 10:37:51 +0000
Message-ID: <510728.c4267292691@nixpkgs.nixlore.dev>
In-Reply-To: <510728@nixpkgs.nixlore.dev>
References: <510728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510728#issuecomment-4267292691
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510728`
Commit: `80bc8a49a71e3e4404722944679cf402158f7b81`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.dvc-gdrive
- python313Packages.dvc-gdrive.dist
- python314Packages.dvc-gdrive
- python314Packages.dvc-gdrive.dist

  :x: 118 packages failed to build:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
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
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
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
- swh

  :white_check_mark: 74 packages built:

- authentik
- netbox
- nixpkgs-manual
- peering-manager
- python313Packages.altcha
- python313Packages.altcha.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.translate-toolkit
- python313Packages.translate-toolkit.dist
- python313Packages.translation-finder
- python313Packages.translation-finder.dist
- python313Packages.weblate-language-data
- python313Packages.weblate-language-data.dist
- python314Packages.altcha
- python314Packages.altcha.dist
- python314Packages.dj-rest-auth
- python314Packages.dj-rest-auth.dist
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.translate-toolkit
- python314Packages.translate-toolkit.dist
- python314Packages.translation-finder
- python314Packages.translation-finder.dist
- python314Packages.weblate-language-data
- python314Packages.weblate-language-data.dist
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

python313Packages.celery
<pre>t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
  /nix/store/cpddva5bzinfkdb7wdkc9xmfx7v8lzrh-python3.13-billiard-4.2.4/lib/python3.13/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=737) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

t/unit/worker/test_worker.py: 10 warnings
  /nix/store/cpddva5bzinfkdb7wdkc9xmfx7v8lzrh-python3.13-billiard-4.2.4/lib/python3.13/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=769) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

t/unit/concurrency/test_prefork.py: 321 warnings
  /nix/store/cpddva5bzinfkdb7wdkc9xmfx7v8lzrh-python3.13-billiard-4.2.4/lib/python3.13/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=726) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_cleanup - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
= 1 failed, 3223 passed, 34 skipped, 3 xfailed, 404 warnings in 101.30s (0:01:41) =</pre>

python314Packages.celery
<pre>t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
t/unit/worker/test_worker.py::test_WorkController::test_with_file_descriptor_safety
  /nix/store/b0j9ll2yz3dja4j6ndli7vxk1qjzh3ll-python3.14-billiard-4.2.4/lib/python3.14/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=746) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

t/unit/worker/test_worker.py: 10 warnings
  /nix/store/b0j9ll2yz3dja4j6ndli7vxk1qjzh3ll-python3.14-billiard-4.2.4/lib/python3.14/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=705) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

t/unit/concurrency/test_prefork.py: 321 warnings
  /nix/store/b0j9ll2yz3dja4j6ndli7vxk1qjzh3ll-python3.14-billiard-4.2.4/lib/python3.14/site-packages/billiard/popen_fork.py:70: DeprecationWarning: This process (pid=769) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_save__restore__delete_group - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
= 1 failed, 3226 passed, 31 skipped, 3 xfailed, 404 warnings in 118.59s (0:01:58) =</pre>

That's a lot of failures, I'll turn to draft for now.
