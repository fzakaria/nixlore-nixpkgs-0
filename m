From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Sat, 04 Jul 2026 02:05:09 +0000
Message-ID: <526194.c4880268270@nixpkgs.nixlore.dev>
In-Reply-To: <526194@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#issuecomment-4880268270
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experimentally implemented the `withGui` option, as well as adressed the other comments on dependencies. I also made a change to the module, which might help with the discoverability part, but willing to get rid of that.
Also just realized I forgot to actually test it before pushing changes... will do that now and fix stuff
