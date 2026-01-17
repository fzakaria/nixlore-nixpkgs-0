From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sat, 17 Jan 2026 17:46:29 +0000
Message-ID: <448921.c3764146665@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3764146665
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [go-acme/lego#2475](https://github.com/go-acme/lego/pull/2475) should fix it in upstream, innit?

I don't think so, that was relased in lego v4.23.0, which was merged into nixpkgs in c1f9d2265b853f148304c50bad66885deb5ab47c, 2025 April. I noticed this in 2025 October on unstable and other people even in December.
