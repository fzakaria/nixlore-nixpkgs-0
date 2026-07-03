From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Fri, 03 Jul 2026 05:05:36 +0000
Message-ID: <538006.c4872772502@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4872772502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that the OS and the tested packages are from the same-ish nixpkgs commit?  Mixing very different versions often causes such complications with Mesa.
