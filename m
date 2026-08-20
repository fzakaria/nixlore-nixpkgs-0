From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: switch location of rules to be removed to `/run`
Date: Thu, 20 Aug 2026 01:21:38 +0000
Message-ID: <551381.c5350012715@nixpkgs.nixlore.dev>
In-Reply-To: <551381@nixpkgs.nixlore.dev>
References: <551381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551381#issuecomment-5350012715
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, made a mistake cherrypicking the commit from my tree.
it should work now, `nixosTests.firewall-nftables` now also works again
