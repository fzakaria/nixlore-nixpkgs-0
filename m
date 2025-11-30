From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Sun, 30 Nov 2025 22:55:11 +0000
Message-ID: <466666.c3593744249@nixpkgs.nixlore.dev>
In-Reply-To: <466666@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#issuecomment-3593744249
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't run nixpkgs-review on a module change. In this case you should build incus-lts.tests and incus.tests
