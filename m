From: "iambmelt" <iambmelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ngrok:_Update_download_refs_for_ngrok,_no_longe?= =?utf-8?q?r_use_equinox.io_and_i=E2=80=A6?=
Date: Thu, 16 Apr 2026 17:39:28 +0000
Message-ID: <486782.rc3095202041@nixpkgs.nixlore.dev>
In-Reply-To: <486782.rc2907454029@nixpkgs.nixlore.dev>
References: <486782@nixpkgs.nixlore.dev> <486782.rc2907454029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486782#discussion_r3095202041
X-GitHub-Login: iambmelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngrok/versions.json b/pkgs/by-name/ng/ngrok/versions.json
> @@ -1,37 +1,37 @@
>  {
>    "linux-386": {
>      "sys": "linux-386",
> -    "url": "https://bin.equinox.io/a/nNTqdX4Ydi/ngrok-v3-3.31.0-linux-386",
> +    "url": "https://bin.ngrok.com/a/nNTqdX4Ydi/ngrok-v3-3.31.0-linux-386",

Hi @bobvanderlinden -- our backend service has been updated to replace the previously `equinox` domain with `ngrok`.

Please let me know if there's anything further blocking
