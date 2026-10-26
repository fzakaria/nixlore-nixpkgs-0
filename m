From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] reaction: 2.5.1 -> 2.6.0; nixos/tests/reaction: test plugins
Date: Mon, 26 Oct 2026 18:15:08 +0000
Message-ID: <579314.c6423855375@nixpkgs.nixlore.dev>
In-Reply-To: <579314@nixpkgs.nixlore.dev>
References: <579314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579314#issuecomment-6423855375
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 579314 -a reaction.passthru.tests`
Commit: [`5b52a43631df4eda74d2dc46ea373b50acd77c17`](https://github.com/NixOS/nixpkgs/commit/5b52a43631df4eda74d2dc46ea373b50acd77c17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b52a43631df4eda74d2dc46ea373b50acd77c17..pull/579314/head))
Merge: [`d36702adfb5ca8052724d7c9f8b509735b7362f1`](https://github.com/NixOS/nixpkgs/commit/d36702adfb5ca8052724d7c9f8b509735b7362f1)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/40372280887/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- reaction
- reaction.passthru.tests.reaction-plugin-httpban
- reaction.passthru.tests.reaction-plugin-ipset
- reaction.passthru.tests.reaction-plugin-nftables
- reaction.passthru.tests.reaction-plugin-virtual
- reaction.passthru.tests.reaction.basic
- reaction.passthru.tests.reaction.firewall
- reaction.passthru.tests.reaction.plugins
