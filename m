From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: disable build-date-dependent irreproducible test
Date: Tue, 27 Oct 2026 19:08:02 +0000
Message-ID: <579447.c6451131443@nixpkgs.nixlore.dev>
In-Reply-To: <579447@nixpkgs.nixlore.dev>
References: <579447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579447#issuecomment-6451131443
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: I'm not 100% sure if this is worth doing on master already instead of going to staging now and getting there in about a week.

@vcunat I agree; I wasn't aware of the other PR #579426 by the time I made mine, nor the mass rebuild that that one pointed out.

Switching this one to target `staging`.
