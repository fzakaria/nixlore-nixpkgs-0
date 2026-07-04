From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python{313,314}Packages.pendulum: fix the build on Darwin
Date: Sat, 04 Jul 2026 18:21:45 +0000
Message-ID: <538441.c4883377943@nixpkgs.nixlore.dev>
In-Reply-To: <538441@nixpkgs.nixlore.dev>
References: <538441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538441#issuecomment-4883377943
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's outdated information, see e.g. PR 537709 (I just picked a random one).

This seems to fall under the last bullet point of https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax. I don’t see any problem with my commit message. Please change the `CONTRIBUTING.md` guidelines if you want to be that prescriptive about it, but `python3Packages.pendulum` seems at least strictly less accurate (since it does not cover the other variant of the package built by Hydra).
