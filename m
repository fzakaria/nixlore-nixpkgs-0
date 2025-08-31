From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sun, 31 Aug 2025 18:48:28 +0000
Message-ID: <438727.c3240339619@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3240339619
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to understand what the reason for backporting is, though. Is it to reduce conflicts when backporting other changes?

I *assume* that @mdaniels5757 just went through PRs with backport label, but without "has port to stable" label and did the missing backport. But it was actually you, @ShamrockLee, who added that backport label in the first place ;)
