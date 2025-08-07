From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.debugpy: 1.8.15 -> 1.8.16
Date: Thu, 07 Aug 2025 02:05:49 +0000
Message-ID: <431621.c3162175245@nixpkgs.nixlore.dev>
In-Reply-To: <431621@nixpkgs.nixlore.dev>
References: <431621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431621#issuecomment-3162175245
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431621`
Commit: `ea23c96e85c60d89715b4206651727b5c16f7a38`

---
### `x86_64-linux`

  :fast_forward: 31 packages marked as broken and skipped:

- python312Packages.django-lasuite
- python312Packages.django-lasuite.dist
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.pulumi
- python312Packages.pulumi-aws
- python312Packages.pulumi-aws.dist
- python312Packages.pulumi.dev
- python312Packages.pulumi.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.dvc-gdrive
- python313Packages.dvc-gdrive.dist
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-aws-native.dist
- python313Packages.pulumi-aws.dist
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-azure-native.dist
- python313Packages.pulumi-command
- python313Packages.pulumi-command.dist
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-hcloud.dist
- python313Packages.pulumi-random
- python313Packages.pulumi-random.dist
- python313Packages.pulumi.dev
- python313Packages.pulumi.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- swh

  :x: 6 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- pretix
- pretix.dist
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 119 packages built:

- authentik
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
- home-assistant-component-tests.debugpy
- home-assistant-component-tests.evohome
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.debugpy
- python312Packages.debugpy.dist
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
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.evohome-async
- python312Packages.evohome-async.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.debugpy
- python313Packages.debugpy.dist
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
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.evohome-async
- python313Packages.evohome-async.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- vscode-extensions.ms-python.python
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/cbspqym2phs03dl5cdwblcby1sfhpjhn-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/cbspqym2phs03dl5cdwblcby1sfhpjhn-froide-0-unstable-2025-07-01-dist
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

pretix
<pre>src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
src/tests/presale/test_event.py::EventIcalDownloadTest::test_include_timezone
  /nix/store/pw3abi2ipj7z78gly161ry9k8hdmp6v4-python3.13-vobject-0.9.9/lib/python3.13/site-packages/vobject/icalendar.py:1751: PytzUsageWarning: The localize method is no longer necessary, as this time zone supports the fold attribute (PEP 495). For more details on migrating to a PEP 495-compliant implementation, see https://pytz-deprecation-shim.readthedocs.io/en/latest/migration.html
    return tzinfo.localize(datetime.datetime(year, month, day, hour, minute, second))

src/tests/presale/test_event.py::EventLocaleTest::test_english_no_region_set
src/tests/presale/test_event.py::EventLocaleTest::test_english_region_US
src/tests/presale/test_event.py::EventLocaleTest::test_german_region_US
src/tests/presale/test_locale.py::LocaleTest::test_set_locale_cookie
  /build/source/src/pretix/presale/views/locale.py:63: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(

src/tests/presale/test_widget.py::WidgetCartTest::test_iframe_entry_view_wrapper
  /build/source/src/pretix/presale/views/__init__.py:503: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime('%a, %d-%b-%Y %H:%M:%S GMT'),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/plugins/sendmail/test_rules.py::test_sendmail_rule_send_time[None-None-UTC-rule1-expected1] - AssertionError: assert datetime.datetime(2025, 8, 8, 9, 0, tzinfo=_PytzShim...
= 1 failed, 5455 passed, 18 skipped, 1 xfailed, 137 warnings, 3 rerun in 242.39s (0:04:02) =</pre>
