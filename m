From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.awkward: 2.8.5 -> 2.8.9
Date: Fri, 26 Sep 2025 12:19:13 +0000
Message-ID: <429815.c3338415174@nixpkgs.nixlore.dev>
In-Reply-To: <429815@nixpkgs.nixlore.dev>
References: <429815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429815#issuecomment-3338415174
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently blocked as `dask-awkward` is incompatible with `dask>=2025.4.0`.
https://github.com/dask-contrib/dask-awkward/pull/582
