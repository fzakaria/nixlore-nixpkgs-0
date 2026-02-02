From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 12.12 -> 12.13
Date: Mon, 02 Feb 2026 18:45:39 +0000
Message-ID: <486353.c3837011020@nixpkgs.nixlore.dev>
In-Reply-To: <486353@nixpkgs.nixlore.dev>
References: <486353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486353#issuecomment-3837011020
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't plan to merge this, since only primecount and openturns depend directly on primesieve and they don't seem to be affected. But others can merge it if they're facing breakage, and I'll reuse this PR to update to v12.13 when it's released.
