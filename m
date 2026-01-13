From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: drop matrix entries which are not reachable, update snaki's matrix handle
Date: Tue, 13 Jan 2026 18:39:31 +0000
Message-ID: <461056.rc2687619288@nixpkgs.nixlore.dev>
In-Reply-To: <461056.patch.b313fad67900@nixpkgs.nixlore.dev>
References: <461056@nixpkgs.nixlore.dev> <461056.patch.b313fad67900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461056#discussion_r2687619288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -24400,7 +24399,6 @@
>    };
>    snaki = {
>      email = "ek@kyouma.net";

```suggestion
    email = "ek@kyouma.net";
    matrix = "@emily:woof.rip";
```
