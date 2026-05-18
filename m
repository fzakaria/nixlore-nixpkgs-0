From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Mon, 18 May 2026 01:24:04 +0000
Message-ID: <516705.c4473371720@nixpkgs.nixlore.dev>
In-Reply-To: <516705@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#issuecomment-4473371720
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice tip on GH actions tmate, thanks ^^

Changed how I do the darwin fixes a bit, should be slightly cleaner now. Some trickery is still required, afaict their Makefile is just somewhat broken for darwin
