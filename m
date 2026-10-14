From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Wed, 14 Oct 2026 10:54:09 +0000
Message-ID: <520425.c6166730462@nixpkgs.nixlore.dev>
In-Reply-To: <520425@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#issuecomment-6166730462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

  openmoji> + echo 'Done building fonts!'
  openmoji> Done building fonts!
  openmoji> buildPhase completed in 1 hours 38 minutes 9 seconds
  openmoji> Running phase: installPhase
  openmoji> install flags: -j4 install
  openmoji> ninja: error: loading 'build.ninja': No such file or directory
  error: Cannot build '/nix/store/03pc8rbxah99q2ga5fzf2n4srb1r7yix-openmoji-17.0.0.drv'.

```
