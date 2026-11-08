From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: use checkFlags instead of checkFlagsArray
Date: Sun, 08 Nov 2026 14:08:52 +0000
Message-ID: <584950.c6722503292@nixpkgs.nixlore.dev>
In-Reply-To: <584950@nixpkgs.nixlore.dev>
References: <584950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584950#issuecomment-6722503292
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Minor nit, but I've (very) slowly started removing this pattern from nixpkgs and ideally no new instances should be introduced when possible.

I wonder how trivial it would be to add a generalized `nixpkgs-vet` feature for arbitrary ratchets? say even just by keyword? CC @mdaniels5757
