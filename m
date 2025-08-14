From: "Majitelll" <Majitelll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Thu, 14 Aug 2025 20:04:44 +0000
Message-ID: <433455.c3189728067@nixpkgs.nixlore.dev>
In-Reply-To: <433455@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#issuecomment-3189728067
X-GitHub-Login: Majitelll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > On MacOS? Because it works for me on Linux.
> > > 
> > > 
> > > No, I'm on `x86_64-linux`.
> > 
> > 
> > That's really weird. What DE are you using?
> 
> That's weird, indeed. I'm using Gnome 48 under Wayland.

The problem was Wayland. Should be fixed now, but it requires XWayland.
