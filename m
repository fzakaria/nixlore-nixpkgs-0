From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: mark web build broken on darwin
Date: Sat, 27 Jun 2026 11:28:47 +0000
Message-ID: <535866.c4817143363@nixpkgs.nixlore.dev>
In-Reply-To: <535866@nixpkgs.nixlore.dev>
References: <535866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535866#issuecomment-4817143363
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is running authelia on darwin even meaningful?

The most common use-case would be running it on a Linux server, so supporting darwin is not critical IMO.
Still, since it *should* work on darwin, it would be a nice-to-have.
