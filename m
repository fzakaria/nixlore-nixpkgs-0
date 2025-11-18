From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 18 Nov 2025 13:58:58 +0000
Message-ID: <461073.rc2538330768@nixpkgs.nixlore.dev>
In-Reply-To: <461073.rc2533041057@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.rc2533041057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r2538330768
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
> @@ -0,0 +1,74 @@
> +{

Thanks, missed it somehow.
Will do and will add basic integration test for it in the evening.
