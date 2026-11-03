From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff, ty: use system zstd
Date: Tue, 03 Nov 2026 18:17:45 +0000
Message-ID: <582771.c6611950334@nixpkgs.nixlore.dev>
In-Reply-To: <582771@nixpkgs.nixlore.dev>
References: <582771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582771#issuecomment-6611950334
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

many of them aren't, since we've been fixing them more as build failures than focusing on the tracking. if you want to work on this issue, for doing testing to find false positives as well as making sure you're not doing duplicate work towards these issues, I'd just work off of staging-next until that gets merged.
