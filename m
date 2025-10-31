From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: avoid passing args around
Date: Fri, 31 Oct 2025 21:12:18 +0000
Message-ID: <457329.c3474915541@nixpkgs.nixlore.dev>
In-Reply-To: <457329@nixpkgs.nixlore.dev>
References: <457329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457329#issuecomment-3474915541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't affect how the user would use the eval code through the CLI, would it?

Nope, that's still the same. Tested it and CI is also happy.
