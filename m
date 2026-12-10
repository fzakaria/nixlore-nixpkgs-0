From: "colin-small" <colin-small@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PACKAGENAME: COSMIC Desktop 1.12.0 has issues after updating from 1.11.0
Date: Thu, 10 Dec 2026 19:43:59 +0000
Message-ID: <600424.c7598270592@nixpkgs.nixlore.dev>
In-Reply-To: <600424@nixpkgs.nixlore.dev>
References: <600424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600424#issuecomment-7598270592
X-GitHub-Login: colin-small
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the wallpapers getting applied, I think it just needs a restart, from what I tested it was working fine. I also had issue regarding the bundles on cosmic-settings, it probably will need a fix upstream, but i am still looking into it

If I select the one that shows a wallpaper, yes, after a reboot the wallpaper applied.

If I select any of the other themes, there seem to be no wallpapers associated with them or something, when I reboot it is still just a gray background but the UI of course is changed to the theme.

Greeter displays the previous wallpaper that is visible in the themes after the reboot.

https://github.com/user-attachments/assets/ecf1383f-764f-487e-9b61-874f92955f87

If I manually check the wallpaper it is black.

https://github.com/user-attachments/assets/8c218e2b-419a-4bd1-8793-5c4da69614e1

If I manually select what looks like it should have been the theme wallpaper under wallpapers it selects but doesn't apply. I will reboot to see if this one even applies or not after a reboot.

https://github.com/user-attachments/assets/361e8767-d9c2-4751-a971-7457d2d166ed
