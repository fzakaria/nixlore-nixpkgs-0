From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: build wrapper with set-default
Date: Thu, 07 May 2026 06:47:53 +0000
Message-ID: <517480.c4394757214@nixpkgs.nixlore.dev>
In-Reply-To: <517480@nixpkgs.nixlore.dev>
References: <517480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517480#issuecomment-4394757214
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the code, I believe `set-default` is better than `set`, so this should be the PR we merge.
