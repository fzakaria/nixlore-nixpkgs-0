From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] onlykey-cli: 1.2.10 -> 1.3.1; onlykey-agent: 1.1.15 -> 1.1.17; python3Packages.kyber-py: init at 1.2
Date: Sun, 06 Dec 2026 23:03:55 +0000
Message-ID: <598438.c7466676676@nixpkgs.nixlore.dev>
In-Reply-To: <598438@nixpkgs.nixlore.dev>
References: <598438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598438#issuecomment-7466676676
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598438 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "python3.14-ecdsa-0.19.2" "python3.13-ecdsa-0.19.2" ]; }'`
Commit: `5e0a864e9ffbd42a87986e1c9fc29063e3b30917`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- onlykey-agent
- onlykey-cli
- python313Packages.kyber-py
- python314Packages.kyber-py

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- onlykey-agent
- onlykey-cli
- python313Packages.kyber-py
- python314Packages.kyber-py
