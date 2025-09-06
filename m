From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.linuxPackages: kernel module fixes
Date: Sat, 06 Sep 2025 14:28:00 +0000
Message-ID: <440075.c3262281333@nixpkgs.nixlore.dev>
In-Reply-To: <440075@nixpkgs.nixlore.dev>
References: <440075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440075#issuecomment-3262281333
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the nvidia module itself is working fine, the `.settings` building against pkgsLLVM is catastrophic, see https://github.com/NixOS/nixpkgs/issues/440546
