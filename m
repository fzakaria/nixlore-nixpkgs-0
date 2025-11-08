From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Sat, 08 Nov 2025 10:34:13 +0000
Message-ID: <444673.rc2506757770@nixpkgs.nixlore.dev>
In-Reply-To: <444673.rc2499849755@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.rc2499849755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r2506757770
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -42,6 +42,8 @@
>  
>  - GHC 8.6, 8.10, 9.0, 9.2, and their package sets have been removed.
>  
> +- `fittrackee` 1.0 has breaking changes and now requires postgres with postgis. The [upgrade guide](https://docs.fittrackee.org/en/upgrading-to-1.0.0.html) has steps to prepare for this upgrade.

There is a draft PR opened a while ago: https://github.com/NixOS/nixpkgs/pull/342424
