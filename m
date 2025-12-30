From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Tue, 30 Dec 2025 19:22:39 +0000
Message-ID: <474174.c3700248879@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3700248879
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already set here, so it should work as long as you use a display manager.

https://github.com/NixOS/nixpkgs/blob/cfe5456da2c3972d4f567b0175ffbc1223914e95/nixos/modules/services/display-managers/default.nix#L235-L239
