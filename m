From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Tue, 16 Dec 2025 02:06:00 +0000
Message-ID: <469082.rc2621493602@nixpkgs.nixlore.dev>
In-Reply-To: <469082.patch.b62bdc5fa0ce@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev> <469082.patch.b62bdc5fa0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#discussion_r2621493602
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix

```suggestion
    description = "Free and open-source Minecraft launcher";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:
> `meta.description` must:
> - Not start with the definite or an indefinite article.
