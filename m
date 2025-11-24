From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Mon, 24 Nov 2025 17:06:28 +0000
Message-ID: <463989.c3571833568@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-3571833568
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming the same behavior here. [Here's my Sunshine config.](https://github.com/keenanweaver/nix-config/blob/main/modules/apps/sunshine/default.nix) I've also noticed sometimes the host machine loses mouse input after closing a connection in Moonlight and have to kill the Sunshine process. It didn't do that in the past.
