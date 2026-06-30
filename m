From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.27.0 -> 0.31.1
Date: Tue, 30 Jun 2026 00:20:16 +0000
Message-ID: <536315.c4838740362@nixpkgs.nixlore.dev>
In-Reply-To: <536315@nixpkgs.nixlore.dev>
References: <536315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536315#issuecomment-4838740362
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that using nodejs 24 or higher would result in build failure on macOS on my end, but I didn’t got a chance to dig into the root cause. I can only get it built on macOS with nodejs 22.
