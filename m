From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Mon, 17 Aug 2026 13:11:50 +0000
Message-ID: <551321.rc3796638103@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792267958@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792267958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796638103
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/ocr.nix b/nixos/tests/nixos-test-driver/ocr.nix
> @@ -0,0 +1,86 @@
> +{

Sure. Could you point me to the WIP PR you have in mind? I can take a look at how it uses pytest and see whether it fits these tests as well.
