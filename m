From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-{builder,releases}: 0.155.0 -> 0.164.0
Date: Thu, 12 Nov 2026 11:50:49 +0000
Message-ID: <581121.c6822813022@nixpkgs.nixlore.dev>
In-Reply-To: <581121@nixpkgs.nixlore.dev>
References: <581121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581121#issuecomment-6822813022
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 581121`
Commit: [`3066df7b17376e084eb7190eacd88a36c9e2c24c`](https://github.com/NixOS/nixpkgs/commit/3066df7b17376e084eb7190eacd88a36c9e2c24c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3066df7b17376e084eb7190eacd88a36c9e2c24c..pull/581121/head))
Merge: [`58d7afc5638b5f991ffb85cbd4162b4752d304bc`](https://github.com/NixOS/nixpkgs/commit/58d7afc5638b5f991ffb85cbd4162b4752d304bc)

Logs: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/43206425667/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector-builder
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp
- opentelemetry-collector (opentelemetry-collector-releases.otelcol)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector-builder
- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opentelemetry-collector-contrib (opentelemetry-collector-releases.otelcol-contrib)

  :white_check_mark: 4 packages built:

- opentelemetry-collector (opentelemetry-collector-releases.otelcol)
- opentelemetry-collector-builder
- opentelemetry-collector-releases.otelcol-k8s
- opentelemetry-collector-releases.otelcol-otlp
