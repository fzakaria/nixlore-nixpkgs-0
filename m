From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exllamav3: 0.0.20 -> 0.0.23
Date: Thu, 05 Mar 2026 19:43:47 +0000
Message-ID: <488873.c4007325742@nixpkgs.nixlore.dev>
In-Reply-To: <488873@nixpkgs.nixlore.dev>
References: <488873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488873#issuecomment-4007325742
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to build it locally finally. Seems that using ``--cores 4`` flag gets around flash-attn build OOM-ing
