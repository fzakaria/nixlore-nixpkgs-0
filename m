From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Thu, 16 Jul 2026 15:27:36 +0000
Message-ID: <516682.rc3596777377@nixpkgs.nixlore.dev>
In-Reply-To: <516682.patch.b2ec4226d084@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev> <516682.patch.b2ec4226d084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#discussion_r3596777377
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq_2/package.nix b/pkgs/by-name/lo/logseq_2/package.nix

Why not just `logseq`, if you aren't going to alias `logseq` to `logseq-og`? Then the alias becomes unnecessary.
