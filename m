From: "0xDracula" <0xDracula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: warp-taskbar not working (cannot open display)
Date: Wed, 13 Aug 2025 11:24:53 +0000
Message-ID: <429481.c3183408163@nixpkgs.nixlore.dev>
In-Reply-To: <429481@nixpkgs.nixlore.dev>
References: <429481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429481#issuecomment-3183408163
X-GitHub-Login: 0xDracula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > For me, it just doesn't start at all, gives - Cannot open display in logs ... The weirdest part is that it just started happened on its own. It works if I manually start from the shell, but still can't open on clicking it.
> > 
> > 
> > how do you check the logs?
> 
> `sudo journalctl -u warp-taskbar.service`

what's your de/wm, and do you've any problems logging out?
