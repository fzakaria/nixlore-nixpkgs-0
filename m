From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.157.0 -> 1.158.0
Date: Mon, 07 Dec 2026 18:10:56 +0000
Message-ID: <598816.c7491543142@nixpkgs.nixlore.dev>
In-Reply-To: <598816@nixpkgs.nixlore.dev>
References: <598816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598816#issuecomment-7491543142
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598816 --tests -p victoriametrics -p vmagent`
Commit: [`3a346949440691547c238df5739610b5e4d33d2d`](https://github.com/NixOS/nixpkgs/commit/3a346949440691547c238df5739610b5e4d33d2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a346949440691547c238df5739610b5e4d33d2d..pull/598816/head))
Merge: [`23c3463ae324a6d4dde762210fc5e20c3b4cc778`](https://github.com/NixOS/nixpkgs/commit/23c3463ae324a6d4dde762210fc5e20c3b4cc778)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/47885716808/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- vmagent.tests.external-promscrape-config (victoriametrics.tests.external-promscrape-config)
- vmagent.tests.remote-write (victoriametrics.tests.remote-write)
- vmagent.tests.vmalert (victoriametrics.tests.vmalert)

  :white_check_mark: 2 packages built:

- victoriametrics
- vmagent

---
### `aarch64-linux`

  :white_check_mark: 3 tests built:

- vmagent.tests.external-promscrape-config (victoriametrics.tests.external-promscrape-config)
- vmagent.tests.remote-write (victoriametrics.tests.remote-write)
- vmagent.tests.vmalert (victoriametrics.tests.vmalert)

  :white_check_mark: 2 packages built:

- victoriametrics
- vmagent
