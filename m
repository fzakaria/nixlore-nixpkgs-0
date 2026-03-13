From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Fri, 13 Mar 2026 16:12:20 +0000
Message-ID: <497549.c4056274824@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4056274824
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you provide telegram-bin ?
> 
> it already succeeded https://hydra.nixos.org/build/323999407

When I build locally it still doesn't work. Do I have to wait for some MR to be merged or sth? On 25.11
(running `sudo nixos-rebuild switch --upgrade-all` without telegram and then with it still gives the same crash on the second run).
