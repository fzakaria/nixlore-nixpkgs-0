From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 02 Nov 2026 01:04:21 +0000
Message-ID: <560397.c6566608966@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6566608966
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to directly contribute to a PR, and I don't really know how to use NixOS modules effectively from other branches of nixpkgs, so I made this file with all the fixes with just `services.suwayomi-server` changed to `services.suwayomi-server-custom` for my own personal use that may be useful.

https://git.sr.ht/~noodlez1232/servers-conf/tree/main/item/support/suwayomi-custom.nix
