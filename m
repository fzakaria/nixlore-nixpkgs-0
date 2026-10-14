From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding wrxvt terminal emulator
Date: Wed, 14 Oct 2026 11:40:58 +0000
Message-ID: <573389.c6167499302@nixpkgs.nixlore.dev>
In-Reply-To: <573389@nixpkgs.nixlore.dev>
References: <573389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573389#issuecomment-6167499302
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the maturity of the upstream project
> > when will it be considered "mature enough" according to your criteria? Just because I published the repo few days ago doesn't mean I have been developing it for quite some time.A
> 
> > whether the package is likely to be used by others
> > there are currently very few terminal emulators supporting sixel and all other features I have implemented, how is a software supposed to be used by others if no one is willing to package and distribute it?
> > Are github stars your unit of measurement?
> 
> I'd like a review form another member

Hello, here's such a review. The arguments laid by prince213 are entirely reasonable.
Consider upstreaming your changes to rxvt-unicode if you want to see them or convincing rxvt-unicode upstream to let you take over the project if they are not active anymore, otherwise, waiting for reputation to build up is an alternative.
