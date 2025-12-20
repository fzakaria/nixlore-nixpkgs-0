From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] micromamba: simplify by copying executable from mamba-cpp
Date: Sat, 20 Dec 2025 12:27:08 +0000
Message-ID: <469965.r3601084935@nixpkgs.nixlore.dev>
In-Reply-To: <469965@nixpkgs.nixlore.dev>
References: <469965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469965#pullrequestreview-3601084935
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From [changes acceptable for release](https://github.com/NixOS/nixpkgs/blob/aba18066b4193d0fe35911bdd3a56ce396a62c7c/CONTRIBUTING.md#changes-acceptable-for-releases), this is not acceptable, but I agree with your reasoning that a working package is better than a broken one, even with major changes.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
