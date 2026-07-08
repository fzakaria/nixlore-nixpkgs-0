From: "Nothing4You" <Nothing4You@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: 0.4.4 -> 0.4.8
Date: Wed, 08 Jul 2026 21:33:42 +0000
Message-ID: <539683.c4919415332@nixpkgs.nixlore.dev>
In-Reply-To: <539683@nixpkgs.nixlore.dev>
References: <539683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539683#issuecomment-4919415332
X-GitHub-Login: Nothing4You
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539683`
Commit: `c0d359c65079975421eca49c46248faa35a5a5fa`

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- prek
- python313Packages.rf-protocols
- python313Packages.rf-protocols.dist
- python314Packages.rf-protocols
- python314Packages.rf-protocols.dist

not sure if this is complete, the first time a ton of packages were built from staging and some failed, the second time only a handful of packages were built. considering that the number of rebuilds was significantly larger against master i suspect something is off with this output.
