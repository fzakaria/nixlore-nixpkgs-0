From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: 0.30.5 -> 0.31.1
Date: Tue, 31 Mar 2026 01:42:09 +0000
Message-ID: <504828.c4159233046@nixpkgs.nixlore.dev>
In-Reply-To: <504828@nixpkgs.nixlore.dev>
References: <504828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504828#issuecomment-4159233046
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `mlx-lm` is broken by [additional validation](https://github.com/ml-explore/mlx/pull/3230) in `mlx` for `rope`.
