From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{initrd-openvpn,incus}: guard glibc-specific paths
Date: Sat, 28 Nov 2026 15:02:45 +0000
Message-ID: <594581.c7241155751@nixpkgs.nixlore.dev>
In-Reply-To: <594581@nixpkgs.nixlore.dev>
References: <594581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594581#issuecomment-7241155751
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you running our incus on non-glibc?

I'm just trying to get musl nixos working for routers and embedded devices, and I've hit quite a few blockers along the way (like this one).
