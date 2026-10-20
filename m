From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Draft: nginx: build dynamic modules outside of pkgs.nginx
Date: Tue, 20 Oct 2026 06:44:02 +0000
Message-ID: <576042.c6285084065@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042#issuecomment-6285084065
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet reviewed this in depth, but this is the direction I think makes sense for nginx dynamic modules. With the current way, dynamic modules don't really have a benefit IMHO :)
