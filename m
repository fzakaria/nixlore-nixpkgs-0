From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 08 Jul 2026 09:58:43 +0000
Message-ID: <487367.rc3542983570@nixpkgs.nixlore.dev>
In-Reply-To: <487367.rc3542882754@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.rc3542882754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3542983570
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -59,6 +63,12 @@ let
>        TimeBasedCredentials = false;
>      };

Somehow the suggestion code-range in the preview is off here (should replace full 51-64). I don't know why this is. But it's correct in my commit, I you descide to cherry-pick it as is.
