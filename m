From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 17:00:47 +0000
Message-ID: <569488.rc4391692020@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391692020
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -418,7 +461,7 @@ in
>        };
>  
>        passwordFile = mkOption {

only this one did not rename?
