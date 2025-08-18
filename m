From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-08-06 -> 0-unstable-2025-08-15
Date: Mon, 18 Aug 2025 14:26:59 +0000
Message-ID: <434278.c3197168221@nixpkgs.nixlore.dev>
In-Reply-To: <434278@nixpkgs.nixlore.dev>
References: <434278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434278#issuecomment-3197168221
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm approving this knowing that the passthru tests are broken, another PR can rework the derivation to take
> 
> #426704
> 
> into account

I don't think we need to rework anything, that PR is just still in staging. The tests should be fixed once it hits master.
