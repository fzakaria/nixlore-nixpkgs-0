From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel: invalid variable name: `KERNEL_KCFLAGS+'
Date: Wed, 24 Dec 2025 00:01:38 +0000
Message-ID: <473637.c3688240423@nixpkgs.nixlore.dev>
In-Reply-To: <473637@nixpkgs.nixlore.dev>
References: <473637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473637#issuecomment-3688240423
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem you’re causing to yourself. If this matters to you then I’d encourage you to open a pull request to fix whatever is necessary, assuming the zfs package even supports these flags. In the meantime I’m closing this as not planned as it is a nonstandard configuration.
