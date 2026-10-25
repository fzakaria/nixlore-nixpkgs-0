From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Sun, 25 Oct 2026 06:13:05 +0000
Message-ID: <555294.c6394270116@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#issuecomment-6394270116
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just now coming back to this. The more I think about this the more I think the goModules fetcher logic should be split out for better composability like rust does it. Sigh.

https://github.com/NixOS/nixpkgs/pull/578640
