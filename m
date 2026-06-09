From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: fix pnpm EROFS error
Date: Tue, 09 Jun 2026 08:36:18 +0000
Message-ID: <529787.r4456789621@nixpkgs.nixlore.dev>
In-Reply-To: <529787@nixpkgs.nixlore.dev>
References: <529787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529787#pullrequestreview-4456789621
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.misskey` is passed locally. The diff is LGTM.

`nixosTests.misskey` was passed on my original pr branch, but failed on master. Is it caused by changes of pnpm?

Reviewed-by: Vonfry <Vonfry@users.noreply.github.com>
