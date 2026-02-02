From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 02 Feb 2026 13:10:59 +0000
Message-ID: <484191.c3835040347@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3835040347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi thank you.
> 
> Restarting the service is more a workaround than a fix I think. But indeed that's what I have done.

And what about using `services.xserver.xkb.layout = "de";`? Do you get the capability to type `€`?
