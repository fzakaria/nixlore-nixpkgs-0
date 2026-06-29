From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-ad-muter: init at 1.0.0
Date: Mon, 29 Jun 2026 21:19:43 +0000
Message-ID: <536212.c4837148834@nixpkgs.nixlore.dev>
In-Reply-To: <536212@nixpkgs.nixlore.dev>
References: <536212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536212#issuecomment-4837148834
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Package does not meet [Nixpkgs guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). I recommend adding the package to your NUR, or adding a `default.nix` file to the upstream repo (or both!). Once your package has grow a community around it in the future, we can reevaluate then. Thanks!

Also vendoring source into nixpkgs is not something that we want to do.
