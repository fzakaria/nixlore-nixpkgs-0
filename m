From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] pnpm.fetchDeps: fix overriding pnpm version for backwards compatibility
Date: Sat, 20 Dec 2025 11:41:34 +0000
Message-ID: <472678.c3677754866@nixpkgs.nixlore.dev>
In-Reply-To: <472678@nixpkgs.nixlore.dev>
References: <472678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472678#issuecomment-3677754866
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt `wealthfolio.pnpmDeps` after reverting it to `pnpm.fetchDeps`, should be good to go.
