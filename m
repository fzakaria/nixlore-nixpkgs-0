From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r & gavl: gate gavl to linux & add the cmake flag to disable
Date: Wed, 05 Aug 2026 07:51:07 +0000
Message-ID: <549406.c5189093077@nixpkgs.nixlore.dev>
In-Reply-To: <549406@nixpkgs.nixlore.dev>
References: <549406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549406#issuecomment-5189093077
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have NO clue why `ffmpeg_*-full`, `ffmpeg-jellyfin`, and `*mlt*`are failing to build. `nix build`-ing them work perfectly fine, and when I tried this with my own attempt (very similar to this), they built.
