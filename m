From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Thu, 05 Nov 2026 02:50:25 +0000
Message-ID: <575244.r5779212711@nixpkgs.nixlore.dev>
In-Reply-To: <575244@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#pullrequestreview-5779212711
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=portprotonqt) has stuff like curl, cabextract, etc. We should probably put those here as runtimeInputs.

Otherwise, been testing the package and it's working well. Thanks for packaging it!
