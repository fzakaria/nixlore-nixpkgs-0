From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable parallel building
Date: Thu, 20 Aug 2026 16:13:21 +0000
Message-ID: <554151.r4984962910@nixpkgs.nixlore.dev>
In-Reply-To: <554151@nixpkgs.nixlore.dev>
References: <554151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554151#pullrequestreview-4984962910
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given how the build still passes and QEMU is unlikely to have upstream race conditions or parallelism bugs during the build, I think this is a very uncontroversial change.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
