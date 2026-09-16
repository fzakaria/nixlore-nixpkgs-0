From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Wed, 16 Sep 2026 03:15:34 +0000
Message-ID: <541907.c5691502772@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5691502772
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks,

blender-oneapi also couldn't find my GPU with the command given above. I built this branch and tried running it on nixos 26.05 (yes I made sure intel compute runtime was part of graphics.extraPackages). It only managed to find my CPU. I have the Intel Arc A370M chip
