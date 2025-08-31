From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.breeze-icons: sort generated qrc for reproducibility
Date: Sun, 31 Aug 2025 19:59:40 +0000
Message-ID: <438547.c3240375604@nixpkgs.nixlore.dev>
In-Reply-To: <438547@nixpkgs.nixlore.dev>
References: <438547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438547#issuecomment-3240375604
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean we wait for that or merge it anyway?

FWIW it would've been nice to see if hydra matches local builds after this change, if not then perhaps we could've managed an additional fix before 6.18 - but I'm also fine with leaving this for after 6.18 makes it in.
