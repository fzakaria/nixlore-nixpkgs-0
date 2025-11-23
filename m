From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pev,readpe}: pev 0-unstable-2020-05-23 -> readpe 0.85.1
Date: Sun, 23 Nov 2025 03:54:47 +0000
Message-ID: <455657.rc2553753177@nixpkgs.nixlore.dev>
In-Reply-To: <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
References: <455657@nixpkgs.nixlore.dev> <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455657#discussion_r2553753177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -359,6 +359,8 @@
>  
>  - `dragonflydb` has been updated from version 0.1.0 to version 1.34.2.
>  
> +- The `pev` package has been updated and renamed to `readpe` to align with the renaming of the upstream project. The names of binaries in the renamed package should be the same. A deprecated alias has been provided for compatibility.

Normally we do not add entries for such minor things
