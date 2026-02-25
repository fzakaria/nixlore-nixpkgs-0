From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.lua-resty-dns: init at 0.23
Date: Wed, 25 Feb 2026 21:54:43 +0000
Message-ID: <460542.c3962325706@nixpkgs.nixlore.dev>
In-Reply-To: <460542@nixpkgs.nixlore.dev>
References: <460542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460542#issuecomment-3962325706
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why not use `buildLuarocksPackage` infra ? looks like it's available https://luarocks.org/modules/avlubimov/lua-resty-dns
