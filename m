From: "tcarrio" <tcarrio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Fri, 17 Apr 2026 15:23:49 +0000
Message-ID: <492656.c4269270247@nixpkgs.nixlore.dev>
In-Reply-To: <492656@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656#issuecomment-4269270247
X-GitHub-Login: tcarrio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up, the upstream project migrated from yarn to pnpm 5 days ago so there's a bit more to do after this change 🥲 

That said, this build is working for me well enough. Only validated some ACP functionality which has had several bugfixes since the commit this targets but it is working.
