From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Tue, 13 Jan 2026 08:31:15 +0000
Message-ID: <479036.c3742819419@nixpkgs.nixlore.dev>
In-Reply-To: <479036@nixpkgs.nixlore.dev>
References: <479036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479036#issuecomment-3742819419
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed build for stable is now cached: https://hydra.nixos.org/build/319306429

It may take another day for the nixos-25.11 channel to advance, but you can already get it from nixos-25.11-small (but that might be missing other things in the cache that haven't been built yet)
