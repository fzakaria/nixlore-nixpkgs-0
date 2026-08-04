From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: add updateScript
Date: Tue, 04 Aug 2026 23:58:47 +0000
Message-ID: <547378.c5185929436@nixpkgs.nixlore.dev>
In-Reply-To: <547378@nixpkgs.nixlore.dev>
References: <547378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547378#issuecomment-5185929436
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen I've updated this PR to add an `update.sh` script constructed by combining aspects from the [`aseprite`](https://github.com/NixOS/nixpkgs/blob/79fc31ef1a1704289a283f3d3e0f37aa8662d736/pkgs/by-name/as/aseprite/update.sh) and [`raindrop`](https://github.com/NixOS/nixpkgs/pull/548272) update scripts. I've also opened #549342 as an alternative so you can choose whichever you prefer.
