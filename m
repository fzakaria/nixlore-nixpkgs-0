From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: `xserver.nix` doesn't enable any window manager by default
Date: Thu, 19 Mar 2026 16:09:37 +0000
Message-ID: <501127.c4091334372@nixpkgs.nixlore.dev>
In-Reply-To: <501127@nixpkgs.nixlore.dev>
References: <501127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501127#issuecomment-4091334372
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is, I couldn't log in at all. Not even into an undecorated xterm which would

This is new to me. It could be an issue with lightdm, or there has been a regression in the xserver module recently. I think I tested this setup in a VM not too long about.
