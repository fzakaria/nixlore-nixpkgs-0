From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: NVENC encoders missing in the default (cached) package
Date: Wed, 09 Dec 2026 12:31:14 +0000
Message-ID: <593181.c7551061047@nixpkgs.nixlore.dev>
In-Reply-To: <593181@nixpkgs.nixlore.dev>
References: <593181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593181#issuecomment-7551061047
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use the cudaSupport override, and add the cuda cache to your system.

https://cache.nixos-cuda.org/
