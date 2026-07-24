From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-storage-queue: 12.15.0 -> 12.17.0
Date: Fri, 24 Jul 2026 12:37:49 +0000
Message-ID: <520407.c5069920958@nixpkgs.nixlore.dev>
In-Reply-To: <520407@nixpkgs.nixlore.dev>
References: <520407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520407#issuecomment-5069920958
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 520407`
Commit: [`35a12eb082d9117214fe4056208747f286109ba2`](https://github.com/NixOS/nixpkgs/commit/35a12eb082d9117214fe4056208747f286109ba2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35a12eb082d9117214fe4056208747f286109ba2..pull/520407/head))
Merge: [`b7a7d087e433d2358c899ef0277b5c0ea93b3b38`](https://github.com/NixOS/nixpkgs/commit/b7a7d087e433d2358c899ef0277b5c0ea93b3b38)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30089549890/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mediagoblin

  :x: 8 packages failed to build:

- lasuite-docs
- python313Packages.celery-redbeat
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.mmcv
- python314Packages.mmengine
- weblate

  :white_check_mark: 65 packages built:

- aks-mcp-server
- azure-cli
- dvc
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-drive
- lasuite-meet
- paperless-ngx
- pretalx
- pretix
- python313Packages.azure-kusto-ingest
- python313Packages.azure-storage-queue
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.azure-kusto-ingest
- python314Packages.azure-storage-queue
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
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
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- tests.home-assistant-components.azure_data_explorer
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mediagoblin

  :x: 8 packages failed to build:

- lasuite-docs
- python313Packages.celery-redbeat
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.mmcv
- python314Packages.mmengine
- tests.home-assistant-components.azure_data_explorer

  :white_check_mark: 64 packages built:

- aks-mcp-server
- azure-cli
- dvc
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-drive
- lasuite-meet
- paperless-ngx
- pretalx
- pretix
- python313Packages.azure-kusto-ingest
- python313Packages.azure-storage-queue
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.azure-kusto-ingest
- python314Packages.azure-storage-queue
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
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
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- weblate
