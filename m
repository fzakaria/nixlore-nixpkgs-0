From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stylelint-lsp: migrate from pnpm_9 to pnpm_11
Date: Sun, 19 Jul 2026 16:40:35 +0000
Message-ID: <530554.c5016525849@nixpkgs.nixlore.dev>
In-Reply-To: <530554@nixpkgs.nixlore.dev>
References: <530554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530554#issuecomment-5016525849
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous force-push was only a rebase to latest master, next will be updating to an unstable commit where upstream is using pnpm 11, so we don't need to vendor a huge lockfile patch.
