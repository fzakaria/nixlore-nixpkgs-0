From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Tue, 08 Sep 2026 02:52:13 +0000
Message-ID: <558886.c5578378485@nixpkgs.nixlore.dev>
In-Reply-To: <558886@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#issuecomment-5578378485
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.tree-sitter` from x86_64-linux 👍
