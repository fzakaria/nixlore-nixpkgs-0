From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-today: init at 0.1.7
Date: Wed, 17 Jun 2026 14:57:51 +0000
Message-ID: <532229.c4731897745@nixpkgs.nixlore.dev>
In-Reply-To: <532229@nixpkgs.nixlore.dev>
References: <532229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532229#issuecomment-4731897745
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package does not meet [Nixpkgs guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). I recommend just adding the package to your NUR.

I also personally think merging packages that are maintained upstream by the nixpkgs maintainer should have a much higher burden then normal packages, as they effectively allow you to push whatever you want to Nixpkgs without anyone else's approval (after the first merge).
