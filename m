From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.0.162 -> 0.0.166
Date: Fri, 24 Oct 2025 04:21:24 +0000
Message-ID: <455114.r3374425458@nixpkgs.nixlore.dev>
In-Reply-To: <455114@nixpkgs.nixlore.dev>
References: <455114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455114#pullrequestreview-3374425458
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with markdown files in this repository
```console
> time /nix/store/hj5rbcy63s3rpz6f7qn510crjk1kk9n2-rumdl-0.0.166/bin/rumdl check --quiet
/nix/store/hj5rbcy63s3rpz6f7qn510crjk1kk9n2-rumdl-0.0.166/bin/rumdl check   0.24s user 0.46s system 102% cpu 0.688 total
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455114`
Commit: `ad23c591bb74cbc0e6438653acb57a89d908b907`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
