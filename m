From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 580.65.06 -> 590.44.01
Date: Wed, 03 Dec 2025 20:05:32 +0000
Message-ID: <467274.c3608627233@nixpkgs.nixlore.dev>
In-Reply-To: <467274@nixpkgs.nixlore.dev>
References: <467274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467274#issuecomment-3608627233
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see an open issue/pr for this yet, but I may have missed it: Is there a package being created yet similar to the older nvidia driver branches where card support was dropped? 1000 series and below lose support when upgrading to 590 from 580.

Not yet since there hasnt been a change to https://forums.developer.nvidia.com/t/current-graphics-driver-releases/28500 yet.

But it looks like the 580xx branch will be the LTS branch that supports those GPUs: https://endoflife.date/nvidia
