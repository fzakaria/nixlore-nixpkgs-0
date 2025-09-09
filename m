From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/safeeyes: Fails on start, and refuses to restart
Date: Tue, 09 Sep 2025 19:22:47 +0000
Message-ID: <441562.c3271994105@nixpkgs.nixlore.dev>
In-Reply-To: <441562@nixpkgs.nixlore.dev>
References: <441562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441562#issuecomment-3271994105
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the module and the package of `safeeyes` lack the `meta.maintainers` list, so I'm guessing they are both unmaintained, hence the lack of pings.
