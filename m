From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 19 Jun 2026 16:41:19 +0000
Message-ID: <532943.c4753346719@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4753346719
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are they just changing defaults, or do they have plans to deprecate and remove `MLFLOW_ALLOW_FILE_STORE`?
> [elided]
> I'll let you decide about the action to take base on that, I am not fully familiar with nixpkgs/OSS's best practices.

Our usual practice is to file upstream bugs with the affected packages and add a comment to your fix with each bug's URL.
