From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: strip volatile fields from dist objects in packuments
Date: Sun, 15 Feb 2026 11:10:31 +0000
Message-ID: <490618.c3904229859@nixpkgs.nixlore.dev>
In-Reply-To: <490618@nixpkgs.nixlore.dev>
References: <490618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490618#issuecomment-3904229859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get one failed build with the new code. I have to figure out why: [numtide/llm-agents.nix#2568](https://github.com/numtide/llm-agents.nix/pull/2568)

Looks like this was just flaky, didn't reproduce.
