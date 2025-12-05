From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma, prisma-engines: 6.18.0 -> 7.0.1
Date: Fri, 05 Dec 2025 12:34:00 +0000
Message-ID: <467188.c3616748514@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188#issuecomment-3616748514
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, didn't catch this when reading @mahmoudajawad's response. +1 to what @Daste745 said, `prisma` should be an alias for `prisma_7`, and `prisma_6` should be used explicitly in packages that require it.
