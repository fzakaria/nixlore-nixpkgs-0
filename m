From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Sat, 11 Jul 2026 22:01:19 +0000
Message-ID: <540847.c4948912882@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-4948912882
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try picking https://github.com/NixOS/nixpkgs/pull/526688 on top to see if it makes it work again?

Can confirm using `firefox` from `nixos-unstable` (while using 8f0500b9660505dc3cb647775fe9a978a74b5283) fixes the issue. 👍
