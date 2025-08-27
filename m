From: "nyankittone" <nyankittone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclang: Nix commands seem to completely hang when copying path '/nix/store/...-clang-19.1.7-lib'
Date: Wed, 27 Aug 2025 16:26:35 +0000
Message-ID: <437522.c3228908199@nixpkgs.nixlore.dev>
In-Reply-To: <437522@nixpkgs.nixlore.dev>
References: <437522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437522#issuecomment-3228908199
X-GitHub-Login: nyankittone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surely this can't be a Nixpkgs bug — Nix should be able to copy any path, regardless of content — so if there is an issue here it must be a Nix one.

That's what I'd think, but for some reason it freezes on this one specific path after updating the channel. I find this very weird.
