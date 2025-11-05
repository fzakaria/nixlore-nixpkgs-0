From: "RealFX-Code" <RealFX-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpi-imager
Date: Wed, 05 Nov 2025 22:44:12 +0000
Message-ID: <454826.c3493917036@nixpkgs.nixlore.dev>
In-Reply-To: <454826@nixpkgs.nixlore.dev>
References: <454826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454826#issuecomment-3493917036
X-GitHub-Login: RealFX-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This will be solved with v2.0.0 [#454282](https://github.com/NixOS/nixpkgs/pull/454282)
> 
> That's all well and good, but what can be done in the meantime?

What I've been doing is downloading the appimage and using that instead until it gets fixed.

https://github.com/raspberrypi/rpi-imager/releases

You also could manually download the OS images and DD them to your SD card(s). (although customization isn't really a thing with that)
