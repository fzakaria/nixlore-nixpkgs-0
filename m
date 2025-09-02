From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Tue, 02 Sep 2025 07:26:24 +0000
Message-ID: <437688.c3244110561@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3244110561
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rerun `nix-build -A vimPlugins.fzf-lua --check` 10 times on aarch nix-community builder, and it didn't fail even once. This is definitely an emulation problem
