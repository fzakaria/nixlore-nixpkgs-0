From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: remove fuse
Date: Thu, 23 Jul 2026 14:56:43 +0000
Message-ID: <542244.c5059929923@nixpkgs.nixlore.dev>
In-Reply-To: <542244@nixpkgs.nixlore.dev>
References: <542244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542244#issuecomment-5059929923
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Mount have been validated directly on my stack with this package :

```
plakar-nixos mount -to /mnt/plakar
info: mounted repository localhost at /mnt/plakar

ls /mnt/plakar
0256d0b9  bb0efff8  bb47873c  f4d356e9
```

Best Regards
