From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Tue, 12 May 2026 14:43:50 +0000
Message-ID: <519015.rc3227358387@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3227358387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -226,7 +226,10 @@
>    "book-nixos-manual": [
>      "index.html#book-nixos-manual"
>    ],
> -  "modular-service-composition": [
> +  "modular-service-bundled": [
> +    "options.html#modular-service-bundled"
> +  ],
> +"modular-service-composition": [

```suggestion
  "modular-service-composition": [
```
