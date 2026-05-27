From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seatd: fix broken sd notify
Date: Wed, 27 May 2026 09:53:16 +0000
Message-ID: <524699.c4553448175@nixpkgs.nixlore.dev>
In-Reply-To: <524699@nixpkgs.nixlore.dev>
References: <524699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524699#issuecomment-4553448175
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might make sense to squash those two commits together, so we're not introducing a package that's broken in the commit that introduces it. WDYT?
