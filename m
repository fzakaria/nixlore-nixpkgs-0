From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: eval and build
Date: Thu, 09 Oct 2025 17:21:58 +0000
Message-ID: <437199.c3386843560@nixpkgs.nixlore.dev>
In-Reply-To: <437199@nixpkgs.nixlore.dev>
References: <437199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437199#issuecomment-3386843560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thanks for that helpful info!

> Overall I'd say the most limiting factor is ingestion of builds by the queue runner. No idea if that will be significantly better by some change soon, e.g. the runner rewrite or some cache.nixos.org changes.

Will we be able to test / know once these are available - or would we have to test building rPackages in practice once that's the case?
