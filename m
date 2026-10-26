From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucc: gate building NCCL on unsupported systems
Date: Mon, 26 Oct 2026 15:32:54 +0000
Message-ID: <574662.c6420053723@nixpkgs.nixlore.dev>
In-Reply-To: <574662@nixpkgs.nixlore.dev>
References: <574662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574662#issuecomment-6420053723
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good! I’ll try to take a look later today to make sure I’ve got broken/badPlatforms set correctly for the pre-Thor Jetson devices in the NCCL expression. But otherwise, your implementation is exactly what I would have done!
