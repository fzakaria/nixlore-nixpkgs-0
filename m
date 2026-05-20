From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: dealing with PyQt6 6.11
Date: Wed, 20 May 2026 10:29:52 +0000
Message-ID: <522183.c4497424259@nixpkgs.nixlore.dev>
In-Reply-To: <522183@nixpkgs.nixlore.dev>
References: <522183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522183#issuecomment-4497424259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I pushed that as 0c58dd4c16fc, as it seems to at least move things forward.  Feel free to improve atop of that.

`rm -r ~/.config/krita*` didn't help for me.  Maybe it's because I'm on NixOS 25.11 now, I don't know.
