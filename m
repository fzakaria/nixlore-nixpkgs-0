From: "RavingGrob" <RavingGrob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Fri, 26 Dec 2025 01:57:29 +0000
Message-ID: <469282.c3691916492@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#issuecomment-3691916492
X-GitHub-Login: RavingGrob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RavingGrob I've been adding media to my libraries with this enabled (and searching for it immediately afterwards works fine), I see this in my logs (just tried with something new now):
>
> ```
> jellyfin[2261]: [15:51:54] [INF] [96] Emby.Server.Implementations.IO.LibraryMonitor: movies (/srv/movies) will be refreshed.
> ```
>
> The test suite also adds a video to the collection: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/jellyfin.nix#L216-L238 .
>

I believe there might be a misunderstanding of what I'm referring to here.
https://github.com/user-attachments/assets/d2322b4a-6d43-4db1-8fed-7ba668bd4b01
https://github.com/user-attachments/assets/e166eb62-9645-477f-88cc-d8f60bab0b12

I cannot see paths on my system until I start typing in the second screenshot, and then hit the "search" button. Adding media to existing libraries and such works just fine.
