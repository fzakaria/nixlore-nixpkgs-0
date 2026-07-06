From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Mon, 06 Jul 2026 22:45:55 +0000
Message-ID: <491344.c4898289771@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-4898289771
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this earlier revision onto master and used its pnpm 11, Electron 42, Node.js 24, and `pnpmBuildHook`. Added the legacy-deploy workaround and pnpm cache metadata needed for offline deployment. I reported 167/167 Nx tasks passing at that revision.

AI-assisted edit: OpenCode (Sol-6.1).
