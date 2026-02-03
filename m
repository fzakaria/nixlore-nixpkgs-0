From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Tue, 03 Feb 2026 07:38:09 +0000
Message-ID: <486323.r3743520005@nixpkgs.nixlore.dev>
In-Reply-To: <486323@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#pullrequestreview-3743520005
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a better solution that doesn't involve pulling in a huge Cargo.lock file into nixpkgs: https://github.com/numtide/llm-agents.nix/pull/2245/changes/66c684ec49a5b9805ddd86bcb402177f7f563071
