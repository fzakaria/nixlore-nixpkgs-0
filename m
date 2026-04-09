From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MakeMKV: add patch to fix application icon on Gnome
Date: Thu, 09 Apr 2026 12:36:56 +0000
Message-ID: <507224.rc3057835097@nixpkgs.nixlore.dev>
In-Reply-To: <507224.rc3055392853@nixpkgs.nixlore.dev>
References: <507224@nixpkgs.nixlore.dev> <507224.rc3055392853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507224#discussion_r3057835097
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makemkv/README.md b/pkgs/by-name/ma/makemkv/README.md
> @@ -0,0 +1,4 @@
> +# makemkv
> +
> +* `app-id.patch` is sourced from [nonguix](https://gitlab.com/nonguix/nonguix/-/blob/2d1f3691546f007c7cd96ae87e4e970fed789182/nongnu/packages/patches/makemkv-app-id.patch)
> +and is available under the [GPLv3 License](https://gitlab.com/nonguix/nonguix/-/blob/2d1f3691546f007c7cd96ae87e4e970fed789182/COPYING).

Oh neat, I didn't realise that patch files supported comments! Have fixed now :)
