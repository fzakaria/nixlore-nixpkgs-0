From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] postgresqlPackages: fix update scripts with PG versioning scheme
Date: Fri, 08 Aug 2025 12:35:58 +0000
Message-ID: <431997.c3167741769@nixpkgs.nixlore.dev>
In-Reply-To: <431997@nixpkgs.nixlore.dev>
References: <431997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431997#issuecomment-3167741769
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped the `plr` update from the original PR, because that's actually a breaking change, even though it comes as a patch version bump only.
