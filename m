From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] shaarli: 0.16.1 -> 0.16.3
Date: Fri, 17 Jul 2026 15:42:26 +0000
Message-ID: <542979.r4724089788@nixpkgs.nixlore.dev>
In-Reply-To: <542979@nixpkgs.nixlore.dev>
References: <542979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542979#pullrequestreview-4724089788
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified as an exact cherry-pick of #542726 against `release-26.05` with the same stable patch ID. The release branch still contained the affected 0.16.1 package expression, and Shaarli 0.16.3 builds successfully on the backport base.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
