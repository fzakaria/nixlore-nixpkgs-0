From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.13.4 -> 0.5.13.5
Date: Tue, 21 Jul 2026 13:19:53 +0000
Message-ID: <543847.r4744998567@nixpkgs.nixlore.dev>
In-Reply-To: <543847@nixpkgs.nixlore.dev>
References: <543847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543847#pullrequestreview-4744998567
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

git log: https://git.kernel.org/pub/scm/utils/dash/dash.git/log/?h=v0.5.13.5

read through the diff, all looks reasonable and non-breaking. built `dash` on x86_64-linux and aarch64-linux, as well as `dash.tests` on x86_64-linux (no idea what r-ryantm failed on). everything looks good.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
