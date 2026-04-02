From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Thu, 02 Apr 2026 01:33:03 +0000
Message-ID: <485220.c4174041849@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-4174041849
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to note that unfortunately I don't have real access to `aarch64-linux` hardware with `kvm`, which feels like an important data point here to isolate if this is AAVMF/macOS/hvf/etc? Maybe a maintainer would be able to run through the combinations in the linked flake and fill in the gap.
