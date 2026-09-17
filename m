From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nodejs_26: 26.8.2 -> 26.9.0
Date: Thu, 17 Sep 2026 17:46:07 +0000
Message-ID: <563999.c5718793965@nixpkgs.nixlore.dev>
In-Reply-To: <563999@nixpkgs.nixlore.dev>
References: <563999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563999#issuecomment-5718793965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodejs-slim_26` seems in trouble on both *64-linux, and especially on aarch there were many retries: https://hydra.nixos.org/build/345893252#tabs-buildsteps

/cc PR https://github.com/NixOS/nixpkgs/pull/563094
