From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stremio-linux-shell: 1.0.2 -> 1.1.2; install more files
Date: Sat, 04 Jul 2026 13:06:48 +0000
Message-ID: <538322.c4882101869@nixpkgs.nixlore.dev>
In-Reply-To: <538322@nixpkgs.nixlore.dev>
References: <538322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538322#issuecomment-4882101869
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538322`
Commit: `6effa7d92700d98234307f571c3cde2b8e632b2a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stremio-linux-shell

tested functionality, LGTM. maybe we can get a `commandLineArgs` argument so that we can disable the window decor and stuff?
edit: forgot to say, feel free to add me to maintainer list if you'd like. `lib.maintainers.fazzi`
