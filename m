From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-desktop: 0.17.0 -> 0.18.0
Date: Mon, 09 Nov 2026 10:43:21 +0000
Message-ID: <585349.c6738033049@nixpkgs.nixlore.dev>
In-Reply-To: <585349@nixpkgs.nixlore.dev>
References: <585349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585349#issuecomment-6738033049
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585349 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "radicle-node-1.10.3" ]; }'`
Commit: `89f98d51bc2420c251e8ce1532898d47140135c9`

---
### `x86_64-linux`

  ✅ 1 package built:

- radicle-desktop

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- radicle-desktop

---
### `aarch64-darwin`

  ✅ 1 package built:

- radicle-desktop

---

radicle-desktop
<pre>   Compiling tauri-plugin-deep-link v2.4.10
   Compiling http-body v1.1.0
   Compiling clap_derive v4.6.1
   Compiling nom v8.0.0
   Compiling thread_local v1.1.10
   Compiling tower-service v0.3.3
   Compiling tower-layer v0.3.3
   Compiling atomic-waker v1.1.2
   Compiling sync_wrapper v1.0.2
   Compiling pxfm v0.1.30
   Compiling unicase v2.9.0
   Compiling tree_magic_mini v3.2.2
   Compiling mime-infer v3.0.0
   Compiling clap v4.6.2
   Compiling moxcms v0.8.1
   Compiling piper v0.2.5
   Compiling fuzzy-matcher v0.3.7
   Compiling http-body-util v0.1.4
   Compiling crossterm v0.29.0
   Compiling png v0.18.1</pre>
