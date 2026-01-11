From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlTestHook: explicitly set encoding to UTF8
Date: Sun, 11 Jan 2026 19:40:43 +0000
Message-ID: <479043.c3735567889@nixpkgs.nixlore.dev>
In-Reply-To: <479043@nixpkgs.nixlore.dev>
References: <479043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479043#issuecomment-3735567889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked a few of the failing packages starting at the top and immediately found a few that seem to be building fine on hydra on master right now. So those seem like regressions.
