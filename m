From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] pnpm_10_latest: init at 10.34.5, migrate consumers
Date: Wed, 02 Sep 2026 20:29:53 +0000
Message-ID: <558969.c5515958284@nixpkgs.nixlore.dev>
In-Reply-To: <558969@nixpkgs.nixlore.dev>
References: <558969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558969#issuecomment-5515958284
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think pnpm_10_34_5 wouldn't scale well (future patch releases would make this awkward)

Maybe an ugly but functional name would be `pnpm_10_latest`? And yes, I would like to migrate all pacakges to this new attribute where possible :D
