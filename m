From: "sjdevries" <sjdevries@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-wifi-hotspot
Date: Tue, 06 Jan 2026 00:18:26 +0000
Message-ID: <476152.c3712556639@nixpkgs.nixlore.dev>
In-Reply-To: <476152@nixpkgs.nixlore.dev>
References: <476152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476152#issuecomment-3712556639
X-GitHub-Login: sjdevries
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to update today I am getting the following:

error: hash mismatch in fixed-output derivation '/nix/store/2gflwnadmzwnf16r6y9skqk28xmwz508-a3fce4b3ee9371eeb7b300fa7e9f291d93986db3.patch.drv':
         specified: sha256-tvWoYvQELYVq1Cr6NG+9kafYFHZloNMuOvaPeIbYlSI=
            got:    sha256-4xQ3iRUlkNpoxHXABhMIgsoDY9nENN/9FtHD3UMyAhc=

Not sure if anyone else is having this issue with the latest update, or if I am just doing something wrong.  First time having a hash mismatch when updating my system.
