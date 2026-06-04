From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scp: migrate to pyproject
Date: Thu, 04 Jun 2026 18:01:22 +0000
Message-ID: <527468.rc3357988227@nixpkgs.nixlore.dev>
In-Reply-To: <527468.rc3347447391@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev> <527468.rc3347447391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468#discussion_r3357988227
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix

I have added a test that successfully runs the `test.py`. This was my first time writing such a test, so there are probably some improvements which could be done to it.
