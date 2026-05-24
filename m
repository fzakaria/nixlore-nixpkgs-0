From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.{orgmode, telescope-nvim}: Incomplete License information
Date: Sun, 24 May 2026 18:00:03 +0000
Message-ID: <522196.c4529547781@nixpkgs.nixlore.dev>
In-Reply-To: <522196@nixpkgs.nixlore.dev>
References: <522196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522196#issuecomment-4529547781
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a bug in the Lua plugins updater

https://github.com/NixOS/nixpkgs/blob/04960e51b0053b99aad88bcf7d475fd0da9ef961/pkgs/development/lua-modules/generated-packages.nix#L5062

CC @NixOS/lua
