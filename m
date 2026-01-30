From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Fri, 30 Jan 2026 20:16:12 +0000
Message-ID: <485407.r3730217023@nixpkgs.nixlore.dev>
In-Reply-To: <485407@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#pullrequestreview-3730217023
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

I also suggest we add `meta.knownVulnerabilities` because having LLMs parse untrusted input is inherently insecure.
