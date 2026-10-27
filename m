From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [backport release-26.05] python3Packages.dulwich: 1.2.15 -> 1.2.21
Date: Tue, 27 Oct 2026 03:30:51 +0000
Message-ID: <579339.c6433043429@nixpkgs.nixlore.dev>
In-Reply-To: <579339@nixpkgs.nixlore.dev>
References: <579339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579339#issuecomment-6433043429
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao the last intermediary just landed in master (it wasn't there this morning). Intermediary cherry-picks added.

I may have cherry-picked the initial version bumps a little too aggressively; I'm happy to drop any of them if it makes a cleaner PR. (I haven't done that many non-trivial backports.)
