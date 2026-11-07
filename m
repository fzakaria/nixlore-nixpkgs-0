From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.async-tiff: fix build with system libs
Date: Sat, 07 Nov 2026 08:27:05 +0000
Message-ID: <584270.c6704481714@nixpkgs.nixlore.dev>
In-Reply-To: <584270@nixpkgs.nixlore.dev>
References: <584270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584270#issuecomment-6704481714
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the `pkgsHostTarget` prefix, but for native builds it shouldn't matter, and I don't want to delay the build fix.
