From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{22,23,git}.compiler-rt: fix no-libc build on aarch64-linux
Date: Thu, 24 Sep 2026 19:37:09 +0000
Message-ID: <566346.r5309272604@nixpkgs.nixlore.dev>
In-Reply-To: <566346@nixpkgs.nixlore.dev>
References: <566346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566346#pullrequestreview-5309272604
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@RossComputerGuy @Ericson2314 - any thoughts? I think this looks an acceptable workaround for now until we can get LLVM rewired as needed. I don't think it puts nixpkgs in a worse position than it is already in.

Reviewed-by: peterwaller-arm <peterwaller-arm@users.noreply.github.com>
