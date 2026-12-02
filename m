From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] {ungoogled-,}chromium,chromedriver: 158.0.8127.88 -> 158.0.8127.107
Date: Wed, 02 Dec 2026 19:11:58 +0000
Message-ID: <596754.r6157162091@nixpkgs.nixlore.dev>
In-Reply-To: <596754@nixpkgs.nixlore.dev>
References: <596754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596754#pullrequestreview-6157162091
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

no-op compared to `master`, thankfully

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596754 --tests`
Commit: `1b7027343f240958a706dfcce8e9538f32a7932e`

---
### `x86_64-linux`

  ✅ 7 tests built:

- chromedriver.tests.version
- flaresolverr.tests.smoke-test
- chromium.tests.nixos
- undetected-chromedriver.tests.version
- gotenberg.tests.gotenberg
- repath-studio.tests.repath-studio
- ungoogled-chromium.tests.nixos

  ✅ 26 packages built:

- chromedriver
- chromium
- decktape
- google-lighthouse
- flaresolverr
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- repath-studio
- gotenberg
- selendroid
- selenium-server-standalone
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- authentik
- ungoogled-chromium
- vhs
- vivliostyle
- vscode-extensions.yzane.markdown-pdf
- wayback
- tinymediamanager
- sharedown

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
