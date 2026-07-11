From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] firewalld: 2.4.2 -> 2.4.3
Date: Sat, 11 Jul 2026 11:42:23 +0000
Message-ID: <535188.c4945363795@nixpkgs.nixlore.dev>
In-Reply-To: <535188@nixpkgs.nixlore.dev>
References: <535188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535188#issuecomment-4945363795
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 535188 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`2818e459b76b3476b96d0938be0b602313a3efce`](https://github.com/NixOS/nixpkgs/commit/2818e459b76b3476b96d0938be0b602313a3efce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2818e459b76b3476b96d0938be0b602313a3efce..pull/535188/head))
Merge: [`bb7c6a4987c84b456b1a66ab63e7cc9b4e9e5c4e`](https://github.com/NixOS/nixpkgs/commit/bb7c6a4987c84b456b1a66ab63e7cc9b4e9e5c4e)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/29151290698/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- firewalld
- firewalld-gui
- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-linux`
:x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld
:white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
