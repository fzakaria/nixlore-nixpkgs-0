From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pumpkin: 0.1.0-unstable-2026-07-25 -> 0.2.0+26.3-26.51
Date: Sun, 20 Sep 2026 13:29:41 +0000
Message-ID: <560973.c5750105683@nixpkgs.nixlore.dev>
In-Reply-To: <560973@nixpkgs.nixlore.dev>
References: <560973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560973#issuecomment-5750105683
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560973`
Commit: `457d21e33c66702df62a017aba8ecb743d740cd9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pumpkin

---

pumpkin
<pre>   Compiling webrtc v0.20.4
   Compiling notify v8.2.0
   Compiling ed25519-dalek v3.0.0
   Compiling image v0.25.10
   Compiling num-bigint v0.5.1
   Compiling sha1 v0.11.0
   Compiling serde_repr v0.1.21
   Compiling ordered-float v5.4.0
   Compiling sysinfo v0.39.6
   Compiling libloading v0.9.0
   Compiling cranelift-native v0.136.0-dev (https://github.com/bytecodealliance/wasmtime?rev=f6b3140dbb1d9b436ef523d14740292c956b0364#f6b3140d)
   Compiling cranelift-frontend v0.136.0-dev (https://github.com/bytecodealliance/wasmtime?rev=f6b3140dbb1d9b436ef523d14740292c956b0364#f6b3140d)
   Compiling wasmtime-wasi-io v49.0.0-dev (https://github.com/bytecodealliance/wasmtime?rev=f6b3140dbb1d9b436ef523d14740292c956b0364#f6b3140d)
   Compiling pumpkin-plugin-runtime v0.1.0-dev+26.2-26.45 (/build/source/crates/pumpkin-plugin-runtime)
   Compiling wasmtime-wasi v49.0.0-dev (https://github.com/bytecodealliance/wasmtime?rev=f6b3140dbb1d9b436ef523d14740292c956b0364#f6b3140d)
   Compiling pumpkin-macros v0.1.0-dev+26.2-26.45 (/build/source/crates/pumpkin-macros)
   Compiling wasmtime-wasi-http v49.0.0-dev (https://github.com/bytecodealliance/wasmtime?rev=f6b3140dbb1d9b436ef523d14740292c956b0364#f6b3140d)
   Compiling pumpkin-protocol v0.1.0-dev+26.2-26.45 (/build/source/crates/pumpkin-protocol)
   Compiling pumpkin-gametest v0.1.0-dev+26.2-26.45 (/build/source/crates/pumpkin-gametest)
   Compiling pumpkin-inventory v0.1.0-dev+26.2-26.45 (/build/source/crates/pumpkin-inventory)</pre>
