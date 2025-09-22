From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.9 -> 1.10.10
Date: Mon, 22 Sep 2025 15:43:54 +0000
Message-ID: <443877.c3319824269@nixpkgs.nixlore.dev>
In-Reply-To: <443877@nixpkgs.nixlore.dev>
References: <443877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443877#issuecomment-3319824269
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it fails no matter the value of `--cores` on my ThreadRipper system. I also can't build the one from `nixpkgs/master`.
However, I was able to build it fine on a Ryzen system.
