From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 2.2.3 -> 2.2.4
Date: Thu, 22 Jan 2026 21:53:46 +0000
Message-ID: <482501.c3786938648@nixpkgs.nixlore.dev>
In-Reply-To: <482501@nixpkgs.nixlore.dev>
References: <482501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482501#issuecomment-3786938648
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this breaks build on aarch64-linux and consequently block channel.
https://hydra.nixos.org/build/319603847
