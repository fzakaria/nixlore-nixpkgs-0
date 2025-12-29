From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Mon, 29 Dec 2025 22:13:54 +0000
Message-ID: <475163.rc2651859972@nixpkgs.nixlore.dev>
In-Reply-To: <475163.patch.2cb47c693133@nixpkgs.nixlore.dev>
References: <475163@nixpkgs.nixlore.dev> <475163.patch.2cb47c693133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475163#discussion_r2651859972
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray-tun/package.nix b/pkgs/by-name/xr/xray-tun/package.nix

```suggestion
buildGoModule (finalAttrs: {
```
