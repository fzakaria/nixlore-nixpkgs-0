From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2: add x-initrd.mount to nixStoreMountOpts
Date: Sun, 20 Sep 2026 05:24:41 +0000
Message-ID: <560805.c5747855777@nixpkgs.nixlore.dev>
In-Reply-To: <560805@nixpkgs.nixlore.dev>
References: <560805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560805#issuecomment-5747855777
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur This test fails without `0001-Don-t-try-to-unmount-nix-or-nix-store.patch` https://github.com/NixOS/nixpkgs/pull/565136
