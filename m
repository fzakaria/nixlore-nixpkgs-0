From: "ysnt-yes" <ysnt-yes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Tue, 19 May 2026 19:16:26 +0000
Message-ID: <522004.c4491199444@nixpkgs.nixlore.dev>
In-Reply-To: <522004@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#issuecomment-4491199444
X-GitHub-Login: ysnt-yes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One note, the formatting requirements are enforced by the lint workflow. nixpkgs has an official formatter (https://github.com/NixOS/nixfmt), it's usually a good idea to run it on the files you modify before you commit them to nixpkgs.

I am 100% setting up a dev vm going forward, nix on wsl2 is a nightmarish hellscape nobody should have to deal with. I think I spent like 6 hours trying to figure out why building one package would sometimes try and build 900+ derivations or sometimes 300 ish... not the 1 I am working on. : )
