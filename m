From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: Fix cross building
Date: Mon, 22 Jun 2026 21:33:25 +0000
Message-ID: <534344.c4773277269@nixpkgs.nixlore.dev>
In-Reply-To: <534344@nixpkgs.nixlore.dev>
References: <534344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534344#issuecomment-4773277269
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do those options that are gated behind the host being unequal to build break native builds? Can they just be unconditional?
