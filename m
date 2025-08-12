From: "chr314" <chr314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Tue, 12 Aug 2025 23:13:11 +0000
Message-ID: <430230.c3181373458@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3181373458
X-GitHub-Login: chr314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just updated my system and it started to show another error 
```
Αυγ 13 02:01:29 systemd[7989]: niri.service: Failed to open /home/chr314/.config/systemd/user/niri.service: No such file or directory
Αυγ 13 02:01:29 systemd[7989]: niri.service: Failed to open /home/chr314/.config/systemd/user/niri.service: No such file or directory
Αυγ 13 02:01:29 systemd[7989]: niri.service: Failed to open /home/chr314/.config/systemd/user/niri.service: No such file or directory
```
it was the same issue as https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3170470952
fixed the link and it works now
