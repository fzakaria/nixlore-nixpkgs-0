From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github: Bump actions/checkout from 6.0.3 to 7.0.1
Date: Fri, 19 Jun 2026 16:01:57 +0000
Message-ID: <533268.c4753118472@nixpkgs.nixlore.dev>
In-Reply-To: <533268@nixpkgs.nixlore.dev>
References: <533268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533268#issuecomment-4753118472
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like it will be a problem for our usecase.

Indeed. Any affected usage will need to enable `allow-unsafe-pr-checkout`.
