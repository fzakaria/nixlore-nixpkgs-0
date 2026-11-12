From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.sigtool: 0.2.2 -> 0.2.3
Date: Thu, 12 Nov 2026 16:04:46 +0000
Message-ID: <587121.r5877758715@nixpkgs.nixlore.dev>
In-Reply-To: <587121@nixpkgs.nixlore.dev>
References: <587121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587121#pullrequestreview-5877758715
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the broken hydra build on linux: https://hydra.nixos.org/build/352361572

Between v0.2.2 and 0.2.3 is little change, it should just fix the linux build and not change anything meaningful in darwin 
diff: https://github.com/nix-community/sigtool/compare/v0.2.2...v0.2.3

ZHF: #584347

Reviewed-by: thesn10 <thesn10@users.noreply.github.com>
