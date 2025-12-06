From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-store-2.33pre20251107_479b6b73
Date: Sat, 06 Dec 2025 17:00:23 +0000
Message-ID: <468358.c3620700093@nixpkgs.nixlore.dev>
In-Reply-To: <468358@nixpkgs.nixlore.dev>
References: <468358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468358#issuecomment-3620700093
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/468358#issuecomment-3620365098
But I don't have any with error

meson.build:1:0: ERROR: Unknown option: "s3-aws-auth"

I'm fine with skipping the installation of nix-store-2.33pre20251107_479b6b73 and waiting for the "pre" suffix to be removed. Is there a way to do this?
