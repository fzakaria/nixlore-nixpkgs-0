From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: short-circuit mergeDefinitions for plain singletons
Date: Tue, 14 Apr 2026 15:48:14 +0000
Message-ID: <509195.c4245268503@nixpkgs.nixlore.dev>
In-Reply-To: <509195@nixpkgs.nixlore.dev>
References: <509195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509195#issuecomment-4245268503
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely, merging module system things has risk of ecosystem breakage. Needs a proper review from the maintainers. Reproducing benchmarks alone is not enough.
