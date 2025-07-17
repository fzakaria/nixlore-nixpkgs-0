From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpy: disable
Date: Thu, 17 Jul 2025 03:19:57 +0000
Message-ID: <425967.r3027562866@nixpkgs.nixlore.dev>
In-Reply-To: <425967@nixpkgs.nixlore.dev>
References: <425967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425967#pullrequestreview-3027562866
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, as upstream [does not support Python 3.10](https://github.com/numpy/numpy/blob/4d833e5df760c382f24ee3eb643dc20c3da4a5a1/pyproject.toml#L19).

Reviewed-by: wegank <wegank@users.noreply.github.com>
