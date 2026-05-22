From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] docker_28: mark as vulnerable
Date: Fri, 22 May 2026 15:24:52 +0000
Message-ID: <523061.c4520013191@nixpkgs.nixlore.dev>
In-Reply-To: <523061@nixpkgs.nixlore.dev>
References: <523061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523061#issuecomment-4520013191
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without being the maintainer of docker, IMO this is intended do be used within the `docker_28` definition. Just like it was done in https://github.com/NixOS/nixpkgs/blob/release-24.11/pkgs/applications/virtualization/docker/default.nix#L404-L409
