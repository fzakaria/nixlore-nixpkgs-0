From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus-admin-gtk4: init at 1.2.0
Date: Sat, 22 Aug 2026 18:21:50 +0000
Message-ID: <555421.rc3836702440@nixpkgs.nixlore.dev>
In-Reply-To: <555421.patch.b765b4e0fd39@nixpkgs.nixlore.dev>
References: <555421@nixpkgs.nixlore.dev> <555421.patch.b765b4e0fd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555421#discussion_r3836702440
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix

```suggestion
    tag = finalAttrs.version;
```
