From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Mon, 25 May 2026 12:51:00 +0000
Message-ID: <498040.c4534387762@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4534387762
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll update this branch to 0.21.0 a bit later, now that opentelemetry-api is merged to staging I should find time to rebase and test 0.21.0 on staging too

The destination of this PR was set to master to make it easier to test the stuff out, despite relatively large amount of rebuilds - it is much faster to build and test vllm from here than after the staging rebase.
