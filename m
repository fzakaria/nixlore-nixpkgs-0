From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: run tests without the network-access disable patch
Date: Tue, 13 Oct 2026 19:14:40 +0000
Message-ID: <573523.r5508716539@nixpkgs.nixlore.dev>
In-Reply-To: <573523@nixpkgs.nixlore.dev>
References: <573523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573523#pullrequestreview-5508716539
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I manually built `opentelemetry-cpp.passthru.tests` on x86_64-linux.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573523`
Commit: `4cdc4ddac303a3c48359b0b24c48107082d24911`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- azure-sdk-for-cpp.core-tracing-opentelemetry
- nginxModules.otel
- opentelemetry-cpp
- python313Packages.pluto
- python313Packages.pytango
- python313Packages.quango
- python314Packages.pluto
- python314Packages.pytango
- python314Packages.quango
- tango-cpp
- tango-database

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
