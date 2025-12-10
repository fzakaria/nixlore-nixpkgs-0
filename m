From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Wed, 10 Dec 2025 09:42:06 +0000
Message-ID: <455502.rc2605913138@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2605913138
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -25,7 +25,7 @@
>  
>  ### Breaking changes {#sec-nixpkgs-release-26.05-lib-breaking}
>  
> -- Create the first release note entry in this section!
> +- `corepack_latest` has been removed, as Corepack is no longer distributed with Node.js.

This is a library but not a Nixpkgs library (`lib`) 🫠
