From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfdeck: init at 0.3.0
Date: Sun, 05 Apr 2026 19:03:50 +0000
Message-ID: <507022.rc3037232129@nixpkgs.nixlore.dev>
In-Reply-To: <507022.r4059749798@nixpkgs.nixlore.dev>
References: <507022@nixpkgs.nixlore.dev> <507022.r4059749798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507022#discussion_r3037232129
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfmon/package.nix b/pkgs/by-name/pe/perfmon/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-zgFF/YqnJYjr1qeXQOFWGYUhjosG8OOaFG9TERIvTvA=";
```
