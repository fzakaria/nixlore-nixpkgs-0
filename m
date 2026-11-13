From: "MrStickyPiston" <MrStickyPiston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Fri, 13 Nov 2026 18:37:13 +0000
Message-ID: <504370.c6861729119@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-6861729119
X-GitHub-Login: MrStickyPiston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be independent of LUKS, as i could reproduce it on a system with, and on a system without LUKS.
The issue also seems independent of display manager as I could reproduce it on SDDM too.
