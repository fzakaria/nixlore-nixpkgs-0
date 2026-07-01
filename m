From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: add patch for gcc 16
Date: Wed, 01 Jul 2026 19:05:35 +0000
Message-ID: <537420.c4859197515@nixpkgs.nixlore.dev>
In-Reply-To: <537420@nixpkgs.nixlore.dev>
References: <537420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537420#issuecomment-4859197515
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the arg might be better vs a temporary fetch op. Also these patches seem to be sourced from GH so possibly should be changed to `fetchpatch2` in a future pr.
