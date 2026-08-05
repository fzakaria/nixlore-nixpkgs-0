From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: 0.4.2 -> 0.6.1
Date: Wed, 05 Aug 2026 23:02:39 +0000
Message-ID: <549053.rc3724673803@nixpkgs.nixlore.dev>
In-Reply-To: <549053.patch.c25a434d9602@nixpkgs.nixlore.dev>
References: <549053@nixpkgs.nixlore.dev> <549053.patch.c25a434d9602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549053#discussion_r3724673803
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix

```suggestion
  '';
  
  __darwinAllowLocalNetworking = true;
```
