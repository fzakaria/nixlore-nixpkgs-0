From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel updates for 2026-06-01
Date: Wed, 03 Jun 2026 09:58:29 +0000
Message-ID: <526772.c4611143453@nixpkgs.nixlore.dev>
In-Reply-To: <526772@nixpkgs.nixlore.dev>
References: <526772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526772#issuecomment-4611143453
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke `linux_testing` on x86_64-linux, requiring config adjustments at a quick glance:
https://hydra.nixos.org/build/330730729
