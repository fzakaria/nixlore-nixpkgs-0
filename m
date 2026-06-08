From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: terminated by signal SIGSEGV
Date: Mon, 08 Jun 2026 04:25:24 +0000
Message-ID: <528958.c4645474451@nixpkgs.nixlore.dev>
In-Reply-To: <528958@nixpkgs.nixlore.dev>
References: <528958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528958#issuecomment-4645474451
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 
>     1. it still crashes when running with `qutebrowser -T`

Yes

> 
>     2. another QtWebEngine browser has the same issue, for example falkon

```
~ took 7s 
❯ nix run nixpkgs#kdePackages.falkon
```
Yes , Falkon seems to work just fine
