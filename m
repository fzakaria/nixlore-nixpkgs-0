From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: fix CPU build with upstream oneDNN patches
Date: Fri, 10 Oct 2025 10:06:37 +0000
Message-ID: <450369.c3389178134@nixpkgs.nixlore.dev>
In-Reply-To: <450369@nixpkgs.nixlore.dev>
References: <450369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450369#issuecomment-3389178134
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18388132480
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> 
>     * python312Packages.kserve
> 
>     * python312Packages.kserve.dist
> 
>     * python313Packages.kserve
> 
>     * python313Packages.kserve.dist

These failing tests were probably due to resource constraints, timing issues, or test environment problems from running in GitHub Actions.
