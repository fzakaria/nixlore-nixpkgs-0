From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: services.postgresql.dataDir must already exist
Date: Wed, 29 Apr 2026 10:53:00 +0000
Message-ID: <511937.c4343026171@nixpkgs.nixlore.dev>
In-Reply-To: <511937@nixpkgs.nixlore.dev>
References: <511937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511937#issuecomment-4343026171
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda would you say it would be also accepted to make a PR with an option for users to auto-create the data directory before service start (which then defaults to be disabled)?
