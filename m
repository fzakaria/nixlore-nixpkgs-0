From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: fix dir name collision
Date: Tue, 30 Sep 2025 00:28:45 +0000
Message-ID: <447298.c3349501786@nixpkgs.nixlore.dev>
In-Reply-To: <447298@nixpkgs.nixlore.dev>
References: <447298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447298#issuecomment-3349501786
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this because this seems to be an invalid lock file. Not sure how Netdata managed to create this and use it to build their package.
