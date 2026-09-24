From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] chromium,chromedriver: 153.0.8010.52 -> 154.0.8037.57
Date: Thu, 24 Sep 2026 19:11:29 +0000
Message-ID: <566567.c5820513466@nixpkgs.nixlore.dev>
In-Reply-To: <566567@nixpkgs.nixlore.dev>
References: <566567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566567#issuecomment-5820513466
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now waiting for `aarch64-linux` to finish. Will probably take another one or two hours. I intend to merge this shortly after. If the CI owners of `pkgs/development/compilers/rust` need more time, please ~~scream~~ say so.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566567 --additional-package nixosTests.chromium`
Commit: `05dd065bf2679d23415d68dd30102de9a99b4265`

---
### `x86_64-linux`

  ✅ 1 test built:

- nixosTests.chromium

  ✅ 23 packages built:

- chromedriver
- chromium
- aws-azure-login
- google-lighthouse
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- decktape
- percollate
- puppeteer-cli
- repath-studio
- gotenberg
- selendroid
- flaresolverr
- single-file-cli
- selenium-server-standalone
- authentik
- undetected-chromedriver
- wayback
- vhs
- sitespeed-io
- sharedown
