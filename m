From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Mon, 30 Mar 2026 11:00:02 +0000
Message-ID: <475922.c4154114610@nixpkgs.nixlore.dev>
In-Reply-To: <475922@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#issuecomment-4154114610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the jailbreak for geojson, which has already arrived on haskell-updates, moved some changes which ended up in a wrong commit to the correct one, split the maintainer addition into maintainer addition and addition to the haskell packages and lastly ran the script to actually make the maintainer addition take effect.
