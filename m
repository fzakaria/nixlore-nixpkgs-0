From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:42:28 +0000
Message-ID: <438210.rc2404271971@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404271971
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -439,6 +439,7 @@
>    ./services/audio/spotifyd.nix
>    ./services/audio/squeezelite.nix
>    ./services/audio/tts.nix
> +  ./services/audio/upmpdcli.nix

Could you add a release note to `nixos/doc/manual/release-notes/rl-2511.section.md`?
