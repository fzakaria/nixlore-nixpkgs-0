From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Thu, 21 May 2026 22:05:33 +0000
Message-ID: <491888.c4513148029@nixpkgs.nixlore.dev>
In-Reply-To: <491888@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#issuecomment-4513148029
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 491888` Commit: [`3355e03b71f8eb46265dc0c1203f7211fdf4e85c`](https://github.com/NixOS/nixpkgs/commit/3355e03b71f8eb46265dc0c1203f7211fdf4e85c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3355e03b71f8eb46265dc0c1203f7211fdf4e85c..pull/491888/head)) Merge: [`1b8d7f6ec0216262090965a0beb06c4cf449c638`](https://github.com/NixOS/nixpkgs/commit/1b8d7f6ec0216262090965a0beb06c4cf449c638)
> 
> Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26255003960
> ### `x86_64-linux`
> ❌ 3 packages failed to build:
> 
> 
> Error logs: `x86_64-linux`
> 
> ### `aarch64-linux`
> ❌ 3 packages failed to build:
> 
> 
> Error logs: `aarch64-linux`

It seems after #509235 a temporary workaround is needed for projects using flutter workspace, have experienced the same issue building other flutter packages.
