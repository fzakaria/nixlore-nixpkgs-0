From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli_0_2_120: init at 0.2.120
Date: Sat, 02 May 2026 09:06:14 +0000
Message-ID: <514867.r4214778860@nixpkgs.nixlore.dev>
In-Reply-To: <514867@nixpkgs.nixlore.dev>
References: <514867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514867#pullrequestreview-4214778860
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you, this looks great now!

We have a couple more rebuilds due to having enabled `__structuredAttrs`, but that is expected.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514867`
Commit: `0761ce720a833fa0a547370019e5c92a459e83db`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- dioxus-cli
- ente-desktop
- ente-web
- fluffychat-web
- fluffychat-web.pubcache
- graphite
- idmail
- lldap
- lldap-cli
- pagefind
- rauthy
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_117
- wasm-bindgen-cli_0_2_118
- wasm-bindgen-cli_0_2_120
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
