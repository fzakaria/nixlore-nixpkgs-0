From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-26.05] warpgate: 0.26.1 -> 0.29.0
Date: Wed, 23 Sep 2026 15:33:59 +0000
Message-ID: <566232.c5797760381@nixpkgs.nixlore.dev>
In-Reply-To: <566232@nixpkgs.nixlore.dev>
References: <566232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566232#issuecomment-5797760381
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Difference between [91727a4](https://github.com/NixOS/nixpkgs/commit/91727a4128d855657c0c6ae3a5211a2101e03b3f) and original [b71518e](https://github.com/NixOS/nixpkgs/commit/b71518e75222f9dd8fdcef21031221543cb39371) may warrant inspection.

~~`web-ui-package-json.patch` changed due to #544044 which is not backported so is not included.~~
Ughhhh patch rebased on 0.29.0 not 0.28.0, still builds anyways
