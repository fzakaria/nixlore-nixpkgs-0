From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.23.1 -> 4.23.2
Date: Wed, 26 Aug 2026 19:40:58 +0000
Message-ID: <556092.c5430224474@nixpkgs.nixlore.dev>
In-Reply-To: <556092@nixpkgs.nixlore.dev>
References: <556092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556092#issuecomment-5430224474
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like all of those fails depend on alembic, and there is https://github.com/NixOS/nixpkgs/pull/556601. Can you try building these packages on the current master now?
