From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] anki: 25.09.4 -> 26.09.3
Date: Sat, 07 Nov 2026 02:01:35 +0000
Message-ID: <582429.r5809363388@nixpkgs.nixlore.dev>
In-Reply-To: <582429@nixpkgs.nixlore.dev>
References: <582429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582429#pullrequestreview-5809363388
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This LGTM, thank you for getting this updated!

It's unfortunate we've got the darwin build failure, but that's in webkit, not anki, so I don't really think we should let it block updating anki

Reviewed-by: euank <euank@users.noreply.github.com>
