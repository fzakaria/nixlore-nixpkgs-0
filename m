From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] haskellPackages: stackage LTS 24.26 -> LTS 24.27
Date: Mon, 19 Jan 2026 08:08:17 +0000
Message-ID: <478767.c3766994177@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767#issuecomment-3766994177
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't able to do too much in my two weeks this time, hopefully that will be better the next time around. Handing over to @sternenseemann again. hydra has now built this branch, so we should look at the current failures. There are a few things we still need to fix elsewhere (pkgsStatic) or will still take a while until they propagate via staging (pkgsMusl). Have not looked at the other packages, yet.
