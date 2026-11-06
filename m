From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update rtl8188eus aircrack
Date: Fri, 06 Nov 2026 05:47:04 +0000
Message-ID: <583548.c6677972562@nixpkgs.nixlore.dev>
In-Reply-To: <583548@nixpkgs.nixlore.dev>
References: <583548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583548#issuecomment-6677972562
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These build failures were already present before this update (see: https://github.com/NixOS/nixpkgs/pull/563604#issuecomment-5687322595). Also, nixpkgs now defaults to kernel 6.18, so I think this should be fine.
