From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: fix darwin build
Date: Tue, 20 Jan 2026 23:19:35 +0000
Message-ID: <482075.c3775403245@nixpkgs.nixlore.dev>
In-Reply-To: <482075@nixpkgs.nixlore.dev>
References: <482075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482075#issuecomment-3775403245
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your PR has been merged, wouldn't it be better to be just have an unstable version pegged to the latest commit today, then have it go back to a tag release when the next stable comes out?

sidenote, how did you compile for every system? I tried `nixpkgs-review pr 482075 --systems all` and I just got a bunch of errors.
