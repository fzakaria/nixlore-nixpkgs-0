From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetMQTTSimple: 1.28 -> 1.33
Date: Mon, 07 Dec 2026 18:17:44 +0000
Message-ID: <598862.c7491726403@nixpkgs.nixlore.dev>
In-Reply-To: <598862@nixpkgs.nixlore.dev>
References: <598862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598862#issuecomment-7491726403
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD`
Commit: `9a348a0b276825f7456f9549366b1e253e493113` (pre-split version of this PR; the resulting tree is identical to `013dc8038a12`)

---
### `x86_64-linux`

  ✅ 1 package built:

- perlPackages.NetMQTTSimple (perl5Packages.NetMQTTSimple)

Smoke test: pub/sub against a local mosquitto broker, including a broker restart and automatic reconnect/resubscribe, works on 1.33.

Assisted by Claude Code (Claude Opus 5.5).
