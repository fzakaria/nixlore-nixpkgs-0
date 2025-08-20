From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: allow to override ROCM GPU targets
Date: Wed, 20 Aug 2025 16:51:42 +0000
Message-ID: <435263.c3207253632@nixpkgs.nixlore.dev>
In-Reply-To: <435263@nixpkgs.nixlore.dev>
References: <435263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435263#issuecomment-3207253632
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch:

https://github.com/NixOS/nixpkgs/blob/123612722064aab3da85763ef4e6fa84051f58c2/pkgs/development/python-modules/torch/source/default.nix#L177-L193

whisper:

https://github.com/NixOS/nixpkgs/blob/16e07752766ecc03247e38d5cdbaa24ce1f779d0/pkgs/by-name/wh/whisper-cpp/package.nix#L25

So we already have fragmentation. No strong feelings.
