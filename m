From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Sat, 15 Aug 2026 14:52:08 +0000
Message-ID: <504370.c5302763732@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-5302763732
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same password for LUKS as login, and I have GDM set to autologin. Previously, I would enter the LUKS password once and be auto-logged-in to Hyprland with the keyring unlocked, but something changed recently for me and now I'm prompted shortly after login :/

NixOS stable 26.05 for me.
