From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.27.0 -> 2.27.0-p0
Date: Tue, 19 May 2026 08:02:52 +0000
Message-ID: <521704.c4485656630@nixpkgs.nixlore.dev>
In-Reply-To: <521704@nixpkgs.nixlore.dev>
References: <521704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521704#issuecomment-4485656630
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff between 2.27.0 and 2.27.0-p0 is here: https://github.com/timescale/timescaledb/compare/2.27.0...2.27.0-p0

Looks like the migration scripts were borked, so updating *to* 2.27.0 was not possible. So should be good to merge.
