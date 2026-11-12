From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: fix build by using Go 1.26, allow local networking for Darwin tests
Date: Thu, 12 Nov 2026 14:46:21 +0000
Message-ID: <586543.c6826809981@nixpkgs.nixlore.dev>
In-Reply-To: <586543@nixpkgs.nixlore.dev>
References: <586543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586543#issuecomment-6826809981
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586543`
Commit: [`a5bf9987b5f56ccece490c78c776e13256c68619`](https://github.com/NixOS/nixpkgs/commit/a5bf9987b5f56ccece490c78c776e13256c68619) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5bf9987b5f56ccece490c78c776e13256c68619..pull/586543/head))
Merge: [`e257f9f598286624d2ee9d61439939715683eab2`](https://github.com/NixOS/nixpkgs/commit/e257f9f598286624d2ee9d61439939715683eab2)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/43235946133/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diun

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package still failing to build (also failed on master):

- diun
