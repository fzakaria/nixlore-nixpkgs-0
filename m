From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-desktop: fix darwin build
Date: Thu, 02 Jul 2026 08:30:41 +0000
Message-ID: <537716.c4863755360@nixpkgs.nixlore.dev>
In-Reply-To: <537716@nixpkgs.nixlore.dev>
References: <537716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537716#issuecomment-4863755360
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537716 --checkout commit --package vikunja-desktop`
Commit: `f7ad273fd837fa43dce5b10b6f2bf3c12a0a560f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vikunja-desktop

Additional local builds:
- `nix-build -A vikunja-desktop --no-out-link`
- `nix-build --eval-system x86_64-linux -A vikunja-desktop --no-out-link`
