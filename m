From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.beets: 2.8.0 -> 2.9.0
Date: Mon, 13 Apr 2026 08:46:03 +0000
Message-ID: <509143.c4235057601@nixpkgs.nixlore.dev>
In-Reply-To: <509143@nixpkgs.nixlore.dev>
References: <509143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509143#issuecomment-4235057601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As said earlier, all `python314` failures are due to `python314.pkgs.pytest-flask` failing. Other then that all changes are pretty trivial and maintain the structure of the expressions, so I'm merging.
