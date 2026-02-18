From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: use -std=c23 when cross compiling with clang
Date: Wed, 18 Feb 2026 15:15:31 +0000
Message-ID: <491436.rc2822850385@nixpkgs.nixlore.dev>
In-Reply-To: <491436.patch.25b049670b97@nixpkgs.nixlore.dev>
References: <491436@nixpkgs.nixlore.dev> <491436.patch.25b049670b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491436#discussion_r2822850385
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix

```suggestion
    # support more contexts where CC_FOR_BUILD and CC are mismatched.
```
