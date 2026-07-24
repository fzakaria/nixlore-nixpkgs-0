From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-pubsub: 2.34.0 -> 2.39.0
Date: Fri, 24 Jul 2026 15:19:51 +0000
Message-ID: <499972.c5071455663@nixpkgs.nixlore.dev>
In-Reply-To: <499972@nixpkgs.nixlore.dev>
References: <499972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499972#issuecomment-5071455663
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 499972`
Commit: [`7da4a394c7596dc46951d1b1769728d484fcd35a`](https://github.com/NixOS/nixpkgs/commit/7da4a394c7596dc46951d1b1769728d484fcd35a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7da4a394c7596dc46951d1b1769728d484fcd35a..pull/499972/head))
Merge: [`f047e59513c813c949d64a32d9b585eb85a10688`](https://github.com/NixOS/nixpkgs/commit/f047e59513c813c949d64a32d9b585eb85a10688)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30098379765/attempts/1

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- lasuite-docs
- python313Packages.celery-redbeat
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 64 packages built:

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
- python313Packages.google-cloud-pubsub
- python313Packages.google-nest-sdm
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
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
- python314Packages.google-cloud-pubsub
- python314Packages.google-nest-sdm
- python314Packages.kombu
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- tests.home-assistant-components.google_pubsub
- tests.home-assistant-components.nest
- weblate

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- lasuite-docs
- python313Packages.celery-redbeat
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.mmcv
- python314Packages.mmengine
- tests.home-assistant-components.google_pubsub
- tests.home-assistant-components.nest

  :white_check_mark: 62 packages built:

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
- python313Packages.google-cloud-pubsub
- python313Packages.google-nest-sdm
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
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
- python314Packages.google-cloud-pubsub
- python314Packages.google-nest-sdm
- python314Packages.kombu
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.celery-redbeat
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 53 packages built:

- dvc
- dvc-with-remotes
- froide-govplan
- paperless-ngx
- python313Packages.celery
- python313Packages.celery-batches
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
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.celery
- python314Packages.celery-batches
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
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
