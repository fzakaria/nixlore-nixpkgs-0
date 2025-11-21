From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Fri, 21 Nov 2025 12:24:24 +0000
Message-ID: <458358.c3562807272@nixpkgs.nixlore.dev>
In-Reply-To: <458358@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#issuecomment-3562807272
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, the package looks fine, but the patch is quite big, and the fact that they haven't managed to update to support Linux 6.12 a year after it was released does not fill me with confidence for the future maintainability of this package, so I'll wait for a second opinion on whether this is something we feel we can maintain in Nixpkgs.

Thanks @alyssais for the review comments. Right now I am keeping a downstream derivation and hoping to fetch from upstream Nixpkgs soon. As per Morsemicro, they will get this merged in upcoming release updates. @Ma27 @NeQuissimus and others any feedback, much appreciated.
