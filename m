From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Fri, 09 Oct 2026 01:02:38 +0000
Message-ID: <571896.c6072116621@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6072116621
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `obs-studio-plugins.*` failures in the nixpkgs-review run above are pre-existing on master.

Hydra fails them the same way, [obs-shaderfilter](https://hydra.nixos.org/build/347791476) and [obs-dvd-screensaver](https://hydra.nixos.org/build/347791389).
