From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 259.3 -> 259.5
Date: Fri, 13 Mar 2026 19:55:57 +0000
Message-ID: <499420.c4057619430@nixpkgs.nixlore.dev>
In-Reply-To: <499420@nixpkgs.nixlore.dev>
References: <499420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499420#issuecomment-4057619430
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, fair enough. Then let's stick with disabling the offending test and see what the libgudev folks have to say.
> 
> > ran 33 tests locally (all systemd, resolved, systemd-boot, and networkd tests that I could find)
> 
> (fyi, there is `pkgs.systemd.tests`, which contains quite a bit more than 33 tests :P)

Ah, OK, I'm afk now but I can run that later if no one else does so before me.
