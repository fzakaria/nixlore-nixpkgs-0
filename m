From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: drop
Date: Fri, 13 Mar 2026 17:15:09 +0000
Message-ID: <499611.c4056677929@nixpkgs.nixlore.dev>
In-Reply-To: <499611@nixpkgs.nixlore.dev>
References: <499611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499611#issuecomment-4056677929
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: didn't find any examples of setting up aliases for removed postgresql packages. Is there a way to do it in top-level/aliases.nix?

You can do it here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/ext.nix
