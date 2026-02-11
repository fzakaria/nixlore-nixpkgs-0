From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Wed, 11 Feb 2026 10:27:40 +0000
Message-ID: <489040.c3883544867@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#issuecomment-3883544867
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The more this PR is "progressing" I feel it diverges and becomes too complex.

I tend to agree and am totally fine with just closing this. In particular because I'm not an expert in any of these things and therefore can't authoritatively vouch for these changes. The only upside is that I've built all packages using `yarnConfigHook` and they all pass, which gives me some comfort that these changes aren't entirely incorrect.
