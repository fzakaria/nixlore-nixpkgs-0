From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 157.0.8103.38 -> 157.0.8103.50
Date: Wed, 11 Nov 2026 00:31:02 +0000
Message-ID: <586355.r5851687917@nixpkgs.nixlore.dev>
In-Reply-To: <586355@nixpkgs.nixlore.dev>
References: <586355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586355#pullrequestreview-5851687917
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586355 --tests --skip-package sitespeed-io --skip-package repath-studio --skip-package sharedown`
Commit: `3e0c4e1e49b996de2e0f2dea34c980bd06416e9a`

---
### `x86_64-linux`

  ✅ 5 tests built:

- chromedriver.tests.version
- aws-azure-login.tests.aws-azure-login
- undetected-chromedriver.tests.version
- gotenberg.tests.gotenberg
- flaresolverr.tests.smoke-test

  ✅ 22 packages built:

- decktape
- aws-azure-login
- google-lighthouse
- chromium
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- chromedriver
- single-file-cli
- gotenberg
- ungoogled-chromium
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback
- undetected-chromedriver
- flaresolverr
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
