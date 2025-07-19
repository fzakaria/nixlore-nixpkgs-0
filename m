From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] models-dev: init at 0-unstable-2025-07-14
Date: Sat, 19 Jul 2025 10:50:29 +0000
Message-ID: <426628.c3092274608@nixpkgs.nixlore.dev>
In-Reply-To: <426628@nixpkgs.nixlore.dev>
References: <426628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426628#issuecomment-3092274608
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing because in `release-25.05` I'm not in the maintainers list. My suggestion would be to merge #424150 and then to backport #424373, #425045, and #426050.
