From: "davidedellagiustina" <davidedellagiustina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Wed, 12 Aug 2026 07:18:33 +0000
Message-ID: <504370.c5263579931@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-5263579931
X-GitHub-Login: davidedellagiustina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi Were you able to solve this? I believe I'm experiencing the same issue.
My setup:
- latest NixOS stable 26.05;
- Linux 7.1.7;
- full Gnome DE with GDM.

Additionally, no password (not even empty) can unlock my keyring once I get into this state -- the only "solution" is rebooting and hoping the next time it works.
