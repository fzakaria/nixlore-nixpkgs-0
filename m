From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: allow extra table content with nftables
Date: Tue, 26 May 2026 16:25:42 +0000
Message-ID: <524405.c4546175856@nixpkgs.nixlore.dev>
In-Reply-To: <524405@nixpkgs.nixlore.dev>
References: <524405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524405#issuecomment-4546175856
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe, but that shouldn't block this addition.

I'm just not sure this is necessary then, if it's already easily representable with the current module system. At the very least, a note in the option's description stating that it's simply equivalent to something else would be nice. Maybe that's just me though.
