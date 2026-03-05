From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Thu, 05 Mar 2026 03:24:21 +0000
Message-ID: <458819.rc2887362072@nixpkgs.nixlore.dev>
In-Reply-To: <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev> <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#discussion_r2887362072
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpipe1/package.nix b/pkgs/by-name/ud/udpipe1/package.nix

i forgot this on last review
```suggestion
    tag = "v${finalAttrs.version}";
```
