From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.beets: 2.8.0 -> 2.9.0
Date: Sun, 12 Apr 2026 07:22:52 +0000
Message-ID: <509143.c4230986798@nixpkgs.nixlore.dev>
In-Reply-To: <509143@nixpkgs.nixlore.dev>
References: <509143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509143#issuecomment-4230986798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the Python 3.14 support, this should be working once pytest-flask is fixed, as reported in the following tracking issue:

- https://github.com/NixOS/nixpkgs/issues/475732

I will defer that to a later PR if needed.
