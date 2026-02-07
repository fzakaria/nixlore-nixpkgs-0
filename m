From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.plopp: 25.11.0 -> 26.2.0
Date: Sat, 07 Feb 2026 17:39:14 +0000
Message-ID: <487066.r3767475911@nixpkgs.nixlore.dev>
In-Reply-To: <487066@nixpkgs.nixlore.dev>
References: <487066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487066#pullrequestreview-3767475911
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

It's fine on Darwin. Some upstream package has been marked as broken on darwin (but still builds with `NIXPKGS_ALLOW_BROKEN=1`) so I'll have to find it.

Reviewed-by: sarahec <sarahec@users.noreply.github.com>
