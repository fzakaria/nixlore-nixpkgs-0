From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qasync: fix build
Date: Mon, 27 Jul 2026 12:43:54 +0000
Message-ID: <546289.c5091438489@nixpkgs.nixlore.dev>
In-Reply-To: <546289@nixpkgs.nixlore.dev>
References: <546289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546289#issuecomment-5091438489
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546289`
Commit: `f451d227d28672640ddd9ca96cf6a0e8dd8a74d4`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- openfreebuds
- python313Packages.qasync
- python314Packages.qasync

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.qasync

  :white_check_mark: 2 packages built:

- openfreebuds
- python314Packages.qasync

---

python313Packages.qasync
<pre>
Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig</pre>
