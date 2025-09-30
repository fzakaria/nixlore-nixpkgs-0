From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 07:59:43 +0000
Message-ID: <447375.c3350503703@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#issuecomment-3350503703
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: `py-slvs` is broken still (cmake 4 too, though i would *like* to unvendor `solvespace` while fixing it), so freecad on staging-next is still broken. I guess a build against master will have to suffice.
