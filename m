From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: 1.12.1 -> 1.15.0
Date: Fri, 20 Nov 2026 19:08:22 +0000
Message-ID: <586728.c7048262884@nixpkgs.nixlore.dev>
In-Reply-To: <586728@nixpkgs.nixlore.dev>
References: <586728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586728#issuecomment-7048262884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> retroactively

The policy also applies to *commit messages*. Commit messages are "done", when the commits are merged. These commits are not merged, so nothing is "retroactively" here.

Both PR descriptions *and* commit messages will be read in the future as well. I have done plenty of bisections, went way back and had to read old PR descriptions and commit messages. There is no reason why we should not fix this before merging.

Ultimately... I don't care too much. I won't review this PR due to its LLM usage anyway, as per my own policy.
