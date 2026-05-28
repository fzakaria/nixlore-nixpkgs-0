From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Thu, 28 May 2026 07:26:07 +0000
Message-ID: <521218.c4561695272@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4561695272
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed to drop the maintainer-addition commits. The PR is now just the bump + the drop unused rec fix-up.
I've got a busy stretch through the rest of the month, so I'm aiming to pick up the follow-up refactor PR (switch src to fetchFromGitHub, wire passthru.updateScript with nix-update-script) once June rolls around.
I'd like to include the maintainer addition in that follow-up, per the upstream request for more nixpkgs-side manpower noted in [akinomyoga/ble.sh#566](https://github.com/akinomyoga/ble.sh/issues/566). Please take whatever time you need to evaluate it at that point.
