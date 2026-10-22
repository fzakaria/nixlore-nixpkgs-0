From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {cp2k,umpire}: fix cuda builds
Date: Thu, 22 Oct 2026 12:38:11 +0000
Message-ID: <576324.c6340934499@nixpkgs.nixlore.dev>
In-Reply-To: <576324@nixpkgs.nixlore.dev>
References: <576324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576324#issuecomment-6340934499
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, now also Sirius fixed, CP2K should build fine now with CUDA in all dependencies :crossed_fingers: (I got a hash mismatch for nccl from cuda though, while building. Did you also get that?)
