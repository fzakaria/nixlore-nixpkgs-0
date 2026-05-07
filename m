From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: Actually set CLAUDE_CODE_EXECUTABLE
Date: Thu, 07 May 2026 21:57:05 +0000
Message-ID: <517063.c4401488378@nixpkgs.nixlore.dev>
In-Reply-To: <517063@nixpkgs.nixlore.dev>
References: <517063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517063#issuecomment-4401488378
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe `claude-agent-acp.override { claude-code = config.programs.claude-code.finalPackage }` could work here?

That's what I do.
