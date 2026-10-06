From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Tue, 06 Oct 2026 04:51:17 +0000
Message-ID: <570711.c6009573475@nixpkgs.nixlore.dev>
In-Reply-To: <570711@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#issuecomment-6009573475
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my comments from matrix -contributors:
- the requirement to instruct your llm to reading the proper file (as in, the current content in contributing.md, not agents.md) is a minor indicator that you're capable of steering the llm and aren't simply yelling "claude take the wheel!"
  it might seem small, but it is apparently a high enough bar that plenty, even those who should absolutely know better, cannot clear.
- i'm tossing up opening a pr to the contributors file including a request that contributors include their chat transcripts. claude, linear, codex, delta, and i'm sure others, support this natively, and the transcripts can just be exported to a github gist or similar.
  it is apparently not particularly palatable that this be blocking (to my dismay), but perhaps a committer requesting it should be. if you can't provide it that's a skill issue, unfortunately, in the same way violating any of the other contribution rules is. people can make the transcripts up, of course, but this should be treated like malicious behaviour. even claude's strongest soldiers have demonstrated they're capable of doing this. nixpkgs contributors at large should not have to bear the weight of submissions from people who barely know what nix is.
