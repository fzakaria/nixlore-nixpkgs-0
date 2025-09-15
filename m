From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msgpack: drop
Date: Mon, 15 Sep 2025 15:18:03 +0000
Message-ID: <443007.c3292723038@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007#issuecomment-3292723038
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only failures were ROCm packages that have now been dropped from this PR and handled separately by @LunNova, and those are incredibly expensive to build, so I don’t plan to run another review. This should be ready.
