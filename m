From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: disable a failing test
Date: Sun, 21 Dec 2025 21:59:21 +0000
Message-ID: <472230.c3679598553@nixpkgs.nixlore.dev>
In-Reply-To: <472230@nixpkgs.nixlore.dev>
References: <472230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472230#issuecomment-3679598553
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways: Upstream recognises this as an ImageMagick bug (which I [reported](https://github.com/ImageMagick/ImageMagick/issues/8496)).  I expect a WONTFIX.

On another page:  How did ImageMagick-7.1.2-9 end up in `nixos-25.11` anyways, when `master` is still on 7.1.2-8?
