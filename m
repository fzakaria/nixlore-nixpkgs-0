From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij-unwrapped: 0.46.0 -> 0.46.1
Date: Mon, 07 Dec 2026 19:50:17 +0000
Message-ID: <598822.c7494115337@nixpkgs.nixlore.dev>
In-Reply-To: <598822@nixpkgs.nixlore.dev>
References: <598822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598822#issuecomment-7494115337
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598822`
Commit: `7ca959e5291ad5a068c9a464885a76c2bb0187c5`

---
### `x86_64-linux`

  ✅ 5 packages built:

- zellij
- zellij-unwrapped
- skim
- zmate
- vimPlugins.skim

---
### `aarch64-linux`

  ✅ 5 packages built:

- zellij
- zellij-unwrapped
- skim
- zmate
- vimPlugins.skim

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- skim
- vimPlugins.skim

  ✅ 3 packages built:

- zellij
- zellij-unwrapped
- zmate

---

skim
<pre>   Compiling walkdir v2.5.0
   Compiling criterion-plot v0.8.2
   Compiling rayon v1.12.0
   Compiling tinytemplate v1.2.1
   Compiling plotters v0.3.7
   Compiling ciborium v0.2.2
   Compiling serial_test_derive v3.5.0
   Compiling console v0.16.6
   Compiling page_size v0.6.0
   Compiling oorandom v11.1.5
   Compiling anes v0.1.6
   Compiling similar v2.7.0
   Compiling byteorder v1.5.0
   Compiling gnuplot v0.0.46
   Compiling insta v1.49.0
   Compiling criterion v0.8.2
   Compiling serial_test v3.5.0
   Compiling skim v5.9.0 (/nix/var/nix/builds/nix-36129-2934511844/source)
    Finished `release` profile [optimized] target(s) in 13m 13s
error: test run failed</pre>
