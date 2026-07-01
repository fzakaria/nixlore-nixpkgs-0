From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Wed, 01 Jul 2026 19:27:21 +0000
Message-ID: <537035.c4859351649@nixpkgs.nixlore.dev>
In-Reply-To: <537035@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#issuecomment-4859351649
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Suggestion: split into multiple outputs (with the `tw` binary in its own `bin` output) and provide a top-level alias `tw = ocamlPackages.tw.bin`.
> 
> I'll follow your suggestion.

Done.
