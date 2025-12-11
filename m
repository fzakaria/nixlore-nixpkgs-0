From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Thu, 11 Dec 2025 06:15:02 +0000
Message-ID: <465130.rc2609313176@nixpkgs.nixlore.dev>
In-Reply-To: <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2609313176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -178,6 +178,8 @@
>  
>  - `orjail` package has been removed as it is broken by the latest firejail release and seems unmaintained.
>  
> +- `bugwarrior` has been updated to major version 2.0.0 which will likely require manual intervention. See [release notes](https://github.com/GothenburgBitFactory/bugwarrior/releases/tag/2.0.0).

```suggestion
- `python3Packages.bugwarrior` has been updated to major version 2.0.0 which will likely require manual intervention. See [release notes](https://github.com/GothenburgBitFactory/bugwarrior/releases/tag/2.0.0).
```
