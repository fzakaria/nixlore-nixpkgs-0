From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beyla: init at 2.8.5
Date: Wed, 18 Feb 2026 03:40:30 +0000
Message-ID: <491544.rc2820191688@nixpkgs.nixlore.dev>
In-Reply-To: <491544.patch.8d70a3bd4ce0@nixpkgs.nixlore.dev>
References: <491544@nixpkgs.nixlore.dev> <491544.patch.8d70a3bd4ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491544#discussion_r2820191688
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyla/package.nix b/pkgs/by-name/be/beyla/package.nix

```suggestion
    changelog = "https://github.com/grafana/beyla/releases/tag/${finalAttrs.src.tag}";
```
