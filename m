From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Mon, 29 Dec 2025 22:46:46 +0000
Message-ID: <475163.rc2651896030@nixpkgs.nixlore.dev>
In-Reply-To: <475163.rc2651861166@nixpkgs.nixlore.dev>
References: <475163@nixpkgs.nixlore.dev> <475163.rc2651861166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475163#discussion_r2651896030
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray-tun/package.nix b/pkgs/by-name/xr/xray-tun/package.nix

I see they just merge the fix, I think we could ask for a release upstream and wait
No rush.

---

_Just for reference,_ we have unstable [versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)

```diff
- version = "0.0.8";
+ version = "0.0.8-unstable-2025-12-29";
```
