From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: Install 'bootStage2' as 'init' in all non-initrd configs
Date: Wed, 10 Sep 2025 14:17:59 +0000
Message-ID: <441777.r3206408912@nixpkgs.nixlore.dev>
In-Reply-To: <441777@nixpkgs.nixlore.dev>
References: <441777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441777#pullrequestreview-3206408912
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `nom build -f . nixosTests.incus-lts.container --argstr system aarch64-linux` successfully.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
