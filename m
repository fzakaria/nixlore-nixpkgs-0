From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peakrdl-cheader: 1.0.0 -> 1.1.0
Date: Tue, 07 Apr 2026 05:09:48 +0000
Message-ID: <506073.c4196670593@nixpkgs.nixlore.dev>
In-Reply-To: <506073@nixpkgs.nixlore.dev>
References: <506073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506073#issuecomment-4196670593
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > [SystemRDL/PeakRDL-cheader#23](https://github.com/SystemRDL/PeakRDL-cheader/pull/23)
> > 
> > 
> > this is already the case, right? https://github.com/nixos/nixpkgs/blob/d668df279a7f96a5a3a6983d6337aeef7422c9e4/pkgs/development/python-modules/peakrdl-cheader/default.nix#L42
> 
> Do we know if it is lgpl3Only or lgpl3Plus though?

I made https://github.com/NixOS/nixpkgs/pull/507485 that changes it to lgpl3Only. I don't see any language indicating lgpl3Plus would be fitting.
