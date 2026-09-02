From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] os-prober: 1.84 -> 1.85
Date: Wed, 02 Sep 2026 15:58:30 +0000
Message-ID: <554779.rc3916056360@nixpkgs.nixlore.dev>
In-Reply-To: <554779.rc3886757306@nixpkgs.nixlore.dev>
References: <554779@nixpkgs.nixlore.dev> <554779.rc3886757306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554779#discussion_r3916056360
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -99,9 +99,11 @@ import ./make-test-python.nix (
>              desktop-file-utils
>              docbook5
>              docbook_xsl_ns
> +            hello

Ah, I see what you mean - nah, looks good!
