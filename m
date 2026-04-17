From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.16.2 -> 5.17
Date: Fri, 17 Apr 2026 12:54:47 +0000
Message-ID: <510728.c4268146445@nixpkgs.nixlore.dev>
In-Reply-To: <510728@nixpkgs.nixlore.dev>
References: <510728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510728#issuecomment-4268146445
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, looks better now:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510728`
Commit: `103114344cd055c55f4822d92a0fc9a5e30e92bb`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.dvc-gdrive
- python313Packages.dvc-gdrive.dist
- python314Packages.dvc-gdrive
- python314Packages.dvc-gdrive.dist

  :white_check_mark: 192 packages built:

- authentik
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
- netbox
- nixpkgs-manual
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python313Packages.altcha
- python313Packages.altcha.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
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
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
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
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python313Packages.translate-toolkit
- python313Packages.translate-toolkit.dist
- python313Packages.translation-finder
- python313Packages.translation-finder.dist
- python313Packages.weblate-language-data
- python313Packages.weblate-language-data.dist
- python314Packages.altcha
- python314Packages.altcha.dist
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-batches.dist
- python314Packages.celery-redbeat
- python314Packages.celery-redbeat.dist
- python314Packages.celery-singleton
- python314Packages.celery-singleton.dist
- python314Packages.celery.dist
- python314Packages.dj-rest-auth
- python314Packages.dj-rest-auth.dist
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
- python314Packages.drf-spectacular
- python314Packages.drf-spectacular.dist
- python314Packages.drf-standardized-errors
- python314Packages.drf-standardized-errors.dist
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
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.opentelemetry-instrumentation-celery.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.tenant-schemas-celery
- python314Packages.tenant-schemas-celery.dist
- python314Packages.translate-toolkit
- python314Packages.translate-toolkit.dist
- python314Packages.translation-finder
- python314Packages.translation-finder.dist
- python314Packages.weblate-language-data
- python314Packages.weblate-language-data.dist
- swh
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static
