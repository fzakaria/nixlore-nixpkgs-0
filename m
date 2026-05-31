From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.harpoon-lualine: init at 0-unstable-2025-07-28
Date: Sun, 31 May 2026 13:42:45 +0000
Message-ID: <526361.r4396948925@nixpkgs.nixlore.dev>
In-Reply-To: <526361@nixpkgs.nixlore.dev>
References: <526361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526361#pullrequestreview-4396948925
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add the `lualine` dependency like this

https://github.com/NixOS/nixpkgs/blob/183cfa71568e398c8b419f9a763442344b352eda/pkgs/applications/editors/vim/plugins/overrides.nix#L2416-L2418
