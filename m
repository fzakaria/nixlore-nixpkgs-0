From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luarocks-packages-updater: fix broken update script; luaPackages: update on 2025-12-24
Date: Fri, 26 Dec 2025 15:55:38 +0000
Message-ID: <474180.c3693045148@nixpkgs.nixlore.dev>
In-Reply-To: <474180@nixpkgs.nixlore.dev>
References: <474180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474180#issuecomment-3693045148
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  with nix run .#luarocks-packages-updater -- add mega.cmdparse, I noticed  mega.cmdparse,,,,,, was added at the end of the list rather than being sorted but not blocking as far as I am concerned. Ty <3

Oh thanks for reminding, I forgot to come back to that. I sort the list now
