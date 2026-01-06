From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: drop
Date: Tue, 06 Jan 2026 14:56:00 +0000
Message-ID: <473242.c3715016472@nixpkgs.nixlore.dev>
In-Reply-To: <473242@nixpkgs.nixlore.dev>
References: <473242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473242#issuecomment-3715016472
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If @hzeller agrees, then sure, let's drop it.

I tried several hours to get it to work but the API breakage is just too big.
If someone really needs it he can stick to an older nix version or fix upstream, then this package can be easily resurrected.
To make it easy for @hzeller I pushed the necessary changes to drop it.
