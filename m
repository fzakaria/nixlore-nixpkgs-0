From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.monai: 1.5.0 -> 1.5.1
Date: Wed, 10 Dec 2025 03:19:08 +0000
Message-ID: <445297.r3560534484@nixpkgs.nixlore.dev>
In-Reply-To: <445297@nixpkgs.nixlore.dev>
References: <445297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445297#pullrequestreview-3560534484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please fix the hash reproducibility by doing something similar to what numba does in postFetch.
