From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Mon, 17 Aug 2026 14:44:58 +0000
Message-ID: <552047.c5317139206@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5317139206
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't around for 4->5, bit I would personally have tried to do this without duplicating code as much as possible (e.g. a common chicken.nix). Maybe you tried that and it didn't work out, but based on how short "a diff between the original CHICKEN 5 and and my 6 directories" is, it feels like it might be a reasonable option.

In my defence, I didn't know what I was up against and figured this way would be cleaner. However, yes, given how similar it turned out to be, refactoring the commonalities probably makes sense :+1:
