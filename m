From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: change recursive permissions from +w to +rwX
Date: Sun, 23 Aug 2026 01:19:17 +0000
Message-ID: <555543.c5383553103@nixpkgs.nixlore.dev>
In-Reply-To: <555543@nixpkgs.nixlore.dev>
References: <555543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555543#issuecomment-5383553103
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing though that based on the rebuild labels on this PR, that it might be doing _something_ that's breaking existing FODs. Much to think about, happy to try a different approach for the actual bug report than this patch.
