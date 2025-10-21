From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Tue, 21 Oct 2025 16:34:32 +0000
Message-ID: <445120.rc2448977234@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2448846126@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2448846126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2448977234
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix

Ok, I wasn't sure if it was LSP-specific or not. I'll move it to the LSP wrapper.
