From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_squeeze: 1.9.4 -> 1.9.5
Date: Thu, 19 Nov 2026 08:10:38 +0000
Message-ID: <590106.c7003497673@nixpkgs.nixlore.dev>
In-Reply-To: <590106@nixpkgs.nixlore.dev>
References: <590106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590106#issuecomment-7003497673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog mentions "Fix compatibility with PostgreSQL 19 (broken by commit e2b2267d in PG 19rc2.)". Yet, the build for that version still fails.

Needs investigation.
