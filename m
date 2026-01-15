From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst: 0.14.0 -> 0.14.2
Date: Thu, 15 Jan 2026 23:56:17 +0000
Message-ID: <480518.c3757423438@nixpkgs.nixlore.dev>
In-Reply-To: <480518@nixpkgs.nixlore.dev>
References: <480518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480518#issuecomment-3757423438
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe separately cherry-picking https://github.com/nixos/nixpkgs/commit/533f8cf6e2396e335b5fa9041dc095658566d0a9 and https://github.com/nixos/nixpkgs/commit/b6e4a72e837aee46a59a76e1a3edcf10fa6eebb1 would satisfy the bot. Perhaps this is not needed, but it seems like a nice thing to have each commit as a clean cherry-pick from an unstable commit.
