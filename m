From: "philippemnoel" <philippemnoel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Thu, 08 Jan 2026 13:00:23 +0000
Message-ID: <477892.c3723778595@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3723778595
X-GitHub-Login: philippemnoel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * aarch64-darwin
> 
> You claim to have tested this on aarch64-darwin, but cargo-pgrx is marked broken on that platform, IIRC. What did you actually do?

pgrx should work on aarch Darwin, we develop on it daily (pg_search maintainer)
