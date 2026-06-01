From: "bubylou" <bubylou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vintagestory:_1.22.2_=E2=86=92_1.22.3?=
Date: Mon, 01 Jun 2026 16:46:19 +0000
Message-ID: <525965.c4594640135@nixpkgs.nixlore.dev>
In-Reply-To: <525965@nixpkgs.nixlore.dev>
References: <525965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525965#issuecomment-4594640135
X-GitHub-Login: bubylou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thats weird... would you happen to still have both tarballs so we can diffoscope them?
> 
> Also I'm sorry for thw confusion but it really needs to be an ascii/unicode arrow in the commit message: `->` or `→`

Commit fixed. I no longer have the old tar download so I'm not sure what exactly was changed. My only guess is it had something to do with the changes to Mac builds. The [blog post](https://www.vintagestory.at/blog.html/news/1223-maintenance-patch-r445/) for this release was later edited with a note about old Intel Mac build being dropped and new M series Arm builds being added. I made sure it still builds and runs the same on Linux.
