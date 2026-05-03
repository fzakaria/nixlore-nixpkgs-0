From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.*: enable packages that build on aarch64-darwin
Date: Sun, 03 May 2026 15:35:35 +0000
Message-ID: <513246.c4366528548@nixpkgs.nixlore.dev>
In-Reply-To: <513246@nixpkgs.nixlore.dev>
References: <513246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513246#issuecomment-4366528548
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you prefer I target master? Same for #513476 ?

Yes and yes. Otherwise we will only know in a few weeks whether any of that regressed, before any of that is built for darwin again on staging-next.
