From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Fri, 26 Jun 2026 23:08:26 +0000
Message-ID: <535733.c4814007923@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814007923
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also tried clearing the cache:
> > source "$(blesh-share)/ble.sh"
> 
> This doesn't clear the cache. You might try the following:
> 
> $ bash "$(blesh-share)/ble.sh" --clear-cache

Thanks @akinomyoga, I actually did that correctly, I just pasted incorrectly here. I'll update the description! :)
