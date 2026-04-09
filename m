From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-cli: 0.4.19 -> 0.4.21
Date: Thu, 09 Apr 2026 22:04:22 +0000
Message-ID: <508399.r4085717010@nixpkgs.nixlore.dev>
In-Reply-To: <508399@nixpkgs.nixlore.dev>
References: <508399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508399#pullrequestreview-4085717010
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.langgraph-cli` build on `x86_64-linux` (see the nixpkgs-review result for other platforms)
- Verified functionality of `langgraph --help` and `langgraph --version` for all of `python3{12,13,14}Packages.langgraph-cli` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
