From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-pubsub: 2.40.0 -> 2.41.0
Date: Wed, 30 Sep 2026 15:19:50 +0000
Message-ID: <564441.c5914247448@nixpkgs.nixlore.dev>
In-Reply-To: <564441@nixpkgs.nixlore.dev>
References: <564441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564441#issuecomment-5914247448
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 564441`
Commit: [`41c2f3c4e59a9d8a744eef3ec7d302c70e1673d3`](https://github.com/NixOS/nixpkgs/commit/41c2f3c4e59a9d8a744eef3ec7d302c70e1673d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41c2f3c4e59a9d8a744eef3ec7d302c70e1673d3..pull/564441/head))
Merge: [`cc015f66e7b3149da5c940c892feeb9dd7b4b8a2`](https://github.com/NixOS/nixpkgs/commit/cc015f66e7b3149da5c940c892feeb9dd7b4b8a2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/36716468637/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- weblate

  :white_check_mark: 70 packages built:

- dvc
- dvc-with-remotes
- froide-govplan
- froide
- inventree
- lasuite-drive
- lasuite-docs
- lasuite-meet
- pretalx
- mediagoblin
- pretix
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.celery-redbeat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-celery-beat
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.django-filingcabinet
- python313Packages.dvc
- python313Packages.dvc-task
- python313Packages.dvc-hdfs
- python313Packages.flower
- python313Packages.google-cloud-pubsub
- python313Packages.dvclive
- python313Packages.kombu
- python313Packages.google-nest-sdm
- python313Packages.mmengine
- python313Packages.mmcv
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.nameko
- python313Packages.tenant-schemas-celery
- python313Packages.swh-scheduler
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.celery
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.django-structlog
- python314Packages.dvclive
- python314Packages.google-cloud-pubsub
- python314Packages.flower
- python314Packages.kombu
- python314Packages.google-nest-sdm
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.mmcv
- python314Packages.tenant-schemas-celery
- python314Packages.swh-scheduler
- swh
- tests.home-assistant-components.nest
- tests.home-assistant-components.google_pubsub

---
### `aarch64-linux`

  :x: 1 package failed to build:

- inventree

  :white_check_mark: 71 packages built:

- dvc
- dvc-with-remotes
- froide
- froide-govplan
- lasuite-drive
- lasuite-docs
- lasuite-meet
- mediagoblin
- pretalx
- pretix
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.celery-redbeat
- python313Packages.django-celery-results
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-filingcabinet
- python313Packages.django-raster
- python313Packages.djmail
- python313Packages.django-structlog
- python313Packages.dvc
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.google-cloud-pubsub
- python313Packages.google-nest-sdm
- python313Packages.kombu
- python313Packages.dvc-hdfs
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.mmcv
- python313Packages.tenant-schemas-celery
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python313Packages.swh-scheduler
- python314Packages.django-lasuite
- python314Packages.django-google-analytics-app
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.google-cloud-pubsub
- python314Packages.google-nest-sdm
- python314Packages.kombu
- python314Packages.django-raster
- python314Packages.mmengine
- python314Packages.mmcv
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.nameko
- swh
- tests.home-assistant-components.google_pubsub
- paperless-ngx
- tests.home-assistant-components.nest
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 60 packages built:

- dvc
- dvc-with-remotes
- froide-govplan
- mediagoblin
- paperless-ngx
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.google-cloud-pubsub
- python313Packages.google-nest-sdm
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.google-cloud-pubsub
- python314Packages.google-nest-sdm
- python314Packages.kombu
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
