From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.20.11 -> 2.20.13
Date: Sun, 22 Mar 2026 19:57:43 +0000
Message-ID: <501945.c4106881393@nixpkgs.nixlore.dev>
In-Reply-To: <501945@nixpkgs.nixlore.dev>
References: <501945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501945#issuecomment-4106881393
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
>
> Command: `nixpkgs-review pr 501945`
> Commit: [`3b3f71dd95e0b9b5cf26f66cb2f09319a3594bb0`](https://github.com/NixOS/nixpkgs/commit/3b3f71dd95e0b9b5cf26f66cb2f09319a3594bb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b3f71dd95e0b9b5cf26f66cb2f09319a3594bb0..pull/501945/head))
> Merge: [`40890fdde4b44d3dec27529b6f5875c00f08731f`](https://github.com/NixOS/nixpkgs/commit/40890fdde4b44d3dec27529b6f5875c00f08731f)
>
> Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/23409656969
>
>
> ---
> ### `x86_64-linux`
>
>   :white_check_mark: 2 packages built:
>
>
- paperless-ngx
>
- paperless-ngx.dist
>
>
>
> ---
> ### `aarch64-linux`
>
>   :white_check_mark: 2 packages built:
>
>
- paperless-ngx
>
- paperless-ngx.dist
>
>
>
> ---
> ### `x86_64-darwin` (sandbox = relaxed)
>
>   :x: 2 packages failed to build:
>
>
- paperless-ngx
>
- paperless-ngx.dist
>
>
>
> ---
> ### `aarch64-darwin` (sandbox = relaxed)
>
>   :white_check_mark: 2 packages built:
>
>
- paperless-ngx
>
- paperless-ngx.dist
>
>
>

x86_64-darwin was broken before:
https://hydra.nixos.org/job/nixpkgs/unstable/paperless-ngx.x86_64-darwin
