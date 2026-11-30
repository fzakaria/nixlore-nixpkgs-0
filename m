From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: reach Nix store paths through per-toolchain symlinks
Date: Mon, 30 Nov 2026 12:27:22 +0000
Message-ID: <593462.c7278461241@nixpkgs.nixlore.dev>
In-Reply-To: <593462@nixpkgs.nixlore.dev>
References: <593462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593462#issuecomment-7278461241
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a gcroot on top, to make it actually gc-safe.
