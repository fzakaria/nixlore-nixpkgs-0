From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: mark broken on PostgreSQL 19
Date: Fri, 23 Oct 2026 17:39:23 +0000
Message-ID: <577914.c6371001269@nixpkgs.nixlore.dev>
In-Reply-To: <577914@nixpkgs.nixlore.dev>
References: <577914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577914#issuecomment-6371001269
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can do that once PG19 is out of beta, but not before. It's fine to have the build fail while that's the case. Also see https://github.com/NixOS/nixpkgs/pull/577886#issuecomment-6370963288.
