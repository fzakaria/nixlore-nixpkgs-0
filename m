From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.2.73 -> 0.2.77
Date: Sat, 26 Sep 2026 02:34:03 +0000
Message-ID: <566998.r5324227609@nixpkgs.nixlore.dev>
In-Reply-To: <566998@nixpkgs.nixlore.dev>
References: <566998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566998#pullrequestreview-5324227609
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No license changes.
```console
> tree
.
└── rumdl-x86_64-linux
    ├── bin
    │   └── rumdl
    └── share
        ├── bash-completion
        │   └── completions
        │       └── rumdl.bash
        ├── fish
        │   └── vendor_completions.d
        │       └── rumdl.fish
        └── zsh
            └── site-functions
                └── _rumdl

10 directories, 4 files
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566998`
Commit: `867053a5795f45bd57cb66a5d0f8d8c1848ea3bd`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
