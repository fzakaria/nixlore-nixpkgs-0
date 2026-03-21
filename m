From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Sat, 21 Mar 2026 23:35:19 +0000
Message-ID: <501068.rc2970534109@nixpkgs.nixlore.dev>
In-Reply-To: <501068.rc2970394889@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev> <501068.rc2970394889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#discussion_r2970534109
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rizu/writable-userdata.patch b/pkgs/by-name/ri/rizu/writable-userdata.patch
> @@ -0,0 +1,358 @@
> +Submodule aqua contains modified content

Yes using `sed` can account for a large portion of this patch.
