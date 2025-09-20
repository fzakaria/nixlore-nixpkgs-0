From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 20 Sep 2025 21:59:14 +0000
Message-ID: <444721.c3315286007@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3315286007
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL is in a good shape, no blockers. While `sdl2-compat` is still in more closures than i would like via ffmpeg, and `sdl3` is still somewhat large pulling `gtk4` and all its dependencies, SDL is generally very stable and in a good spot to be maintained for the duration of an entire NixOS release cycle.,
