From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Thu, 19 Feb 2026 15:03:27 +0000
Message-ID: <475043.c3927845273@nixpkgs.nixlore.dev>
In-Reply-To: <475043@nixpkgs.nixlore.dev>
References: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043#issuecomment-3927845273
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That update not only broke `settings.port` and `settings.host`, it broke configuration of scanservjs via the module entirely.
