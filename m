From: "yuuzi41" <yuuzi41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/decklink: cannot build the kernel module
Date: Sat, 19 Sep 2026 01:12:49 +0000
Message-ID: <564754.c5738149900@nixpkgs.nixlore.dev>
In-Reply-To: <564754@nixpkgs.nixlore.dev>
References: <564754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564754#issuecomment-5738149900
X-GitHub-Login: yuuzi41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that Blackmagic Desktop Video 16.2 or later can use `strscpy_pad` .
