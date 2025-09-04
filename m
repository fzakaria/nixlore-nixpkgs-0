From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix typos in md files
Date: Thu, 04 Sep 2025 13:00:41 +0000
Message-ID: <439306.rc2322055464@nixpkgs.nixlore.dev>
In-Reply-To: <439306.patch.64fb0fc99b32@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev> <439306.patch.64fb0fc99b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306#discussion_r2322055464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
> @@ -33,7 +33,7 @@ A very basic configuration may look like this:
>  
>  This will start the oCIS server and make it available at `https://localhost:9200`
>  
> -However to make this configuration work you will need generate a configuration.
> +However to make this configuration work you will need to generate a configuration.

```suggestion
However, to make this configuration work, you will need to generate a configuration.
```
