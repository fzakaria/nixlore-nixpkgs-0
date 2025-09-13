From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Sat, 13 Sep 2025 22:37:52 +0000
Message-ID: <438943.rc2346994178@nixpkgs.nixlore.dev>
In-Reply-To: <438943.r3221472134@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev> <438943.r3221472134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#discussion_r2346994178
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/ym_info.json b/pkgs/by-name/ya/yandex-music/ym_info.json
> @@ -1,6 +1,6 @@
>  {
> -  "version": "5.57.0",
> -  "exe_name": "Yandex_Music_x64_5.57.0.exe",
> -  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.57.0.exe",
> -  "exe_hash": "sha256-FIr77eH0ksKSLDJBbyTSd/Qkwd1UFc/VFJ3GEnbOD90="
> +  "version": "5.63.1",
> +  "exe_name": "Yandex_Music_x64_5.63.1.exe",
> +  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.63.1.exe",

If the tag is unstable, can we assume this one is stable?
