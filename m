From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: 5.6.0 -> 5.7.0
Date: Tue, 04 Nov 2025 11:22:30 +0000
Message-ID: <458403.c3485461462@nixpkgs.nixlore.dev>
In-Reply-To: <458403@nixpkgs.nixlore.dev>
References: <458403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458403#issuecomment-3485461462
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for this PR!
> 
> It seems that the updating mechanism based on r-ryantm (update-bot) broke, https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ar/archi/update.sh
> 
> Looks like the remote urls changed, and the binaries are now hosted on github. Could you update the links in the script & verify that it's still working? Then we should get automatic updates again.

Hi,

Yes but the issue is the dev have change url & make mistake too you can look here :

https://github.com/archimatetool/archi.io/releases/tag/57
But https://github.com/archimatetool/archi.io/releases/tag/5.7.0 is empty.
So im not sure what is pattern in next update is little confuse.

Best Regards
