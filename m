From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cassandra-driver: 3.30.0 -> 3.30.1
Date: Thu, 23 Jul 2026 19:01:52 +0000
Message-ID: <542523.c5062261688@nixpkgs.nixlore.dev>
In-Reply-To: <542523@nixpkgs.nixlore.dev>
References: <542523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542523#issuecomment-5062261688
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 542523`
Commit: [`36c1b83668d3a06dfbf03756a8e1285bfdc31689`](https://github.com/NixOS/nixpkgs/commit/36c1b83668d3a06dfbf03756a8e1285bfdc31689) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36c1b83668d3a06dfbf03756a8e1285bfdc31689..pull/542523/head))
Merge: [`f78c64a8e3b35516ebc7ca9e48213a17507511f0`](https://github.com/NixOS/nixpkgs/commit/f78c64a8e3b35516ebc7ca9e48213a17507511f0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30025559603/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mediagoblin

  :x: 10 packages failed to build:

- lasuite-docs
- python313Packages.celery-redbeat
- python313Packages.datasketch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.datasketch
- python314Packages.mmcv
- python314Packages.mmengine
- sylkserver

  :white_check_mark: 61 packages built:

- cassandra (cassandra_4)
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
- python313Packages.cassandra-driver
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
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.swh-export
- python313Packages.swh-objstorage
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.tenant-schemas-celery
- python314Packages.cassandra-driver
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
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.swh-export
- python314Packages.swh-objstorage
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
- swh
- weblate

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mediagoblin

  :x: 10 packages failed to build:

- lasuite-docs
- python313Packages.celery-redbeat
- python313Packages.datasketch
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.celery-redbeat
- python314Packages.datasketch
- python314Packages.mmcv
- python314Packages.mmengine
- sylkserver

  :white_check_mark: 61 packages built:

- cassandra (cassandra_4)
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
- python313Packages.cassandra-driver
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
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.swh-export
- python313Packages.swh-objstorage
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.tenant-schemas-celery
- python314Packages.cassandra-driver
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
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.swh-export
- python314Packages.swh-objstorage
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
- swh
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- mediagoblin

  :x: 11 packages failed to build:

- python313Packages.celery-redbeat
- python313Packages.datasketch
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.swh-export
- python314Packages.celery-redbeat
- python314Packages.datasketch
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.swh-export
- swh

  :white_check_mark: 49 packages built:

- cassandra (cassandra_4)
- dvc
- dvc-with-remotes
- froide-govplan
- paperless-ngx
- python313Packages.cassandra-driver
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
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.swh-objstorage
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.tenant-schemas-celery
- python314Packages.cassandra-driver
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
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.swh-objstorage
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
