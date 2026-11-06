From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: 3.0.5 -> 3.2.0
Date: Fri, 06 Nov 2026 00:24:53 +0000
Message-ID: <582351.c6673175809@nixpkgs.nixlore.dev>
In-Reply-To: <582351@nixpkgs.nixlore.dev>
References: <582351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582351#issuecomment-6673175809
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582351 --tests`
Commit: `4f2175e961dcf928a57f9f203958f9bea0f46b09`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- gpauth.tests.runtime-tls

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- gpauth
- gpauth.tests.runtime-tls
- gpclient

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gpauth.tests.runtime-tls

  :white_check_mark: 2 packages built:

- gpauth
- gpclient
