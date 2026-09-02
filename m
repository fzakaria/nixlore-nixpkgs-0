From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] exiv2: 0.28.8 -> 0.28.9
Date: Wed, 02 Sep 2026 10:43:07 +0000
Message-ID: <558743.c5508312496@nixpkgs.nixlore.dev>
In-Reply-To: <558743@nixpkgs.nixlore.dev>
References: <558743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558743#issuecomment-5508312496
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python3Packages.exiv2`.  Log e.g.:
https://hydra.nixos.org/build/344226401/step/1/log
