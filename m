From: "dudeofawesome" <dudeofawesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman-desktop: no podman-mac-helper
Date: Wed, 29 Apr 2026 23:15:14 +0000
Message-ID: <487166.c4348186610@nixpkgs.nixlore.dev>
In-Reply-To: <487166@nixpkgs.nixlore.dev>
References: <487166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487166#issuecomment-4348186610
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a [custom package for podman-mac-helper](https://github.com/dudeofawesome/nix-config/blob/main/packages/podman-mac-helper/package.nix). With that installed and [added to the containers.conf](https://github.com/dudeofawesome/nix-config/blob/main/modules/configurable/home-manager/podman-desktop.nix#L64-L66), it seems to be functioning well.
