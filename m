From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.8.19 -> 0.4.8.20
Date: Wed, 12 Nov 2025 14:01:10 +0000
Message-ID: <460824.c3522094083@nixpkgs.nixlore.dev>
In-Reply-To: <460824@nixpkgs.nixlore.dev>
References: <460824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460824#issuecomment-3522094083
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a manual "backport" in #460934 instead of doing a git-style one, as there are significant merge conflicts due to changes in the style of the `tor` derivation between 25.05 and unstable.
