From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Sat, 09 May 2026 17:16:59 +0000
Message-ID: <508831.c4413093395@nixpkgs.nixlore.dev>
In-Reply-To: <508831@nixpkgs.nixlore.dev>
References: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831#issuecomment-4413093395
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is partially fixed by bumping to `epoch-1.0.12` but the issue about wallpapers from custom directories is still present as reported by @salva09.

I created this issue under the assumption that we had a NixOS-specific issue but this seems to stem from upstream. This isn't the appropriate issue tracker for this issue and hence am closing it.
