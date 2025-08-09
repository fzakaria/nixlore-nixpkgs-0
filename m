From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_6_15: ath12k_pci fails to init
Date: Sat, 09 Aug 2025 15:19:45 +0000
Message-ID: <432280.c3171616199@nixpkgs.nixlore.dev>
In-Reply-To: <432280@nixpkgs.nixlore.dev>
References: <432280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432280#issuecomment-3171616199
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After spending quite a while writing this all up, turns out it's fixed in linux-firmware 20250808, which is on the nixos-25.05 branch.
