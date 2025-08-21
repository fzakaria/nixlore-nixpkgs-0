From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 18:41:15 +0000
Message-ID: <435633.c3211697529@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3211697529
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What makes it better maintained? I would say that wasmtime is their flagship product, but WAMR has consistent updates and commits. The main benefit to WAMR is that it is more lightweight, builds faster, and it more portable at the cost of some performance.
