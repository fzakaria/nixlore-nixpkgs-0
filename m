From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.distutils: use standard zlib
Date: Mon, 29 Jun 2026 22:43:43 +0000
Message-ID: <536823.r4595886440@nixpkgs.nixlore.dev>
In-Reply-To: <536823@nixpkgs.nixlore.dev>
References: <536823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536823#pullrequestreview-4595886440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good to me.
Would you mind opening a tracking issue to replace all other uses of libz with zlib too? We'd ideally turn libz into an alias.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
