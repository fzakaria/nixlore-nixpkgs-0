From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.2.74.477.g3be53afe -> 1.2.82.428.g0ac8be2b
Date: Sat, 28 Feb 2026 21:44:32 +0000
Message-ID: <494452.rc2867930861@nixpkgs.nixlore.dev>
In-Reply-To: <494452.rc2867918208@nixpkgs.nixlore.dev>
References: <494452@nixpkgs.nixlore.dev> <494452.rc2867918208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494452#discussion_r2867930861
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
> @@ -79,7 +81,9 @@ let
>      glib
>      gtk3
>      harfbuzz
> +    libayatana-indicator
>      libayatana-appindicator

Just checked and yes it does.
