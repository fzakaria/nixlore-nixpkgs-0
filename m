From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_prometheus:_3.10.0_=E2=86=92_3.11.2?=
Date: Sun, 19 Apr 2026 18:34:52 +0000
Message-ID: <510020.r4136380337@nixpkgs.nixlore.dev>
In-Reply-To: <510020@nixpkgs.nixlore.dev>
References: <510020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510020#pullrequestreview-4136380337
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to run fine and tests succeed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510020 --additional-package prometheus.tests`
Commit: `bef8e3b8ecb0957038b894f4989db0a11af4f034`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- prometheus
- prometheus.cli
- prometheus.doc
- prometheus.tests.prometheus.alertmanager
- prometheus.tests.prometheus.alertmanager-ntfy
- prometheus.tests.prometheus.config-reload
- prometheus.tests.prometheus.federation
- prometheus.tests.prometheus.prometheus-pair
- prometheus.tests.prometheus.pushgateway
- prometheus.tests.prometheus.remote-write
- prometheus.tests.prometheus.ui

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
