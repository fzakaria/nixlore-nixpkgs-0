From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synfigstudio: 1.5.3 -> 1.5.5; modernize
Date: Fri, 07 Aug 2026 13:27:01 +0000
Message-ID: <550168.c5217648961@nixpkgs.nixlore.dev>
In-Reply-To: <550168@nixpkgs.nixlore.dev>
References: <550168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550168#issuecomment-5217648961
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin build currently fails to eval due to frei0r
Most likely fixed by https://github.com/NixOS/nixpkgs/pull/549747
