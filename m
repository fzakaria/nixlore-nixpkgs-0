From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy-bin: 1.36.0 -> 1.36.2
Date: Mon, 20 Oct 2025 13:06:00 +0000
Message-ID: <453199.r3356398188@nixpkgs.nixlore.dev>
In-Reply-To: <453199@nixpkgs.nixlore.dev>
References: <453199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453199#pullrequestreview-3356398188
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

"Builds", tests looks OK.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453199`
Commit: `ef3d6442d4cfc40c6ca4b1711b652906c98d54de`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- envoy-bin

@lukegb The `envoy` package is affected by the same issues, could you please take a look?

https://github.com/envoyproxy/envoy/releases/tag/v1.35.6
https://github.com/envoyproxy/envoy/releases/tag/v1.35.5

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
