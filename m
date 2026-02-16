From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mastodon-py: patch to use graphemeu
Date: Mon, 16 Feb 2026 20:22:37 +0000
Message-ID: <491118.c3910383136@nixpkgs.nixlore.dev>
In-Reply-To: <491118@nixpkgs.nixlore.dev>
References: <491118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491118#issuecomment-3910383136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, let's just apply https://github.com/halcy/Mastodon.py/commit/939c7508414e950922c518260a9ba5a5853aeef2 using `fetchpatch`.
