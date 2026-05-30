From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: also fetch git dependencies in FOD
Date: Sat, 30 May 2026 07:35:18 +0000
Message-ID: <524015.r4394924919@nixpkgs.nixlore.dev>
In-Reply-To: <524015@nixpkgs.nixlore.dev>
References: <524015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524015#pullrequestreview-4394924919
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The clojureHome hash hasn't been updated, but I guess it's okay since the program is working fine and it'll be updated on next release anyways. Other than this, changes LGTM.

@NixOS/nixpkgs-merge-bot merge

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524015`
Commit: `d9612069489a532dc532756c983077495f08e9b0`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- repath-studio

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
