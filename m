From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: remove lib.options.mkPackageOptionMD
Date: Tue, 07 Oct 2025 19:45:19 +0000
Message-ID: <448409.rc2411718786@nixpkgs.nixlore.dev>
In-Reply-To: <448409.rc2411641565@nixpkgs.nixlore.dev>
References: <448409@nixpkgs.nixlore.dev> <448409.rc2411641565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448409#discussion_r2411718786
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -278,6 +278,8 @@
>  - `reaction` has been updated to version 2, which includes some breaking changes.
>    For more information, [check the release article](https://blog.ppom.me/en-reaction-v2).
>  
> +- `lib.options.mkPackageOptionMD` has been removed, following its deprecation in NixOS 24.11.

Good call, will add that.
