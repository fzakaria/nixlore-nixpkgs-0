From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: use sys.excepthook() to print CalledProcessError exceptions
Date: Sat, 07 Feb 2026 10:37:38 +0000
Message-ID: <487065.c3864119943@nixpkgs.nixlore.dev>
In-Reply-To: <487065@nixpkgs.nixlore.dev>
References: <487065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487065#issuecomment-3864119943
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is backporting to release-25.11 correct? I don't remember where staging-nixos commits go

Yeah I think so, we don't have an equivalent branch to `staging-nixos` there.
