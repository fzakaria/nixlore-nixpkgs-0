From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x32edit: fails to launch
Date: Sun, 25 Oct 2026 11:57:23 +0000
Message-ID: <578570.c6397332451@nixpkgs.nixlore.dev>
In-Reply-To: <578570@nixpkgs.nixlore.dev>
References: <578570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578570#issuecomment-6397332451
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comprehensive bug report!
I just tried to run ``x32-edit`` on ``nixos-version 26.11.20261015.fe13242 (Zokor)``, and it ran just fine.
I also tried your flake in a vm, using ``nix-run`` and that works as well.
How did you test?
