From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF-xen: init
Date: Thu, 21 May 2026 14:16:29 +0000
Message-ID: <521333.c4509144310@nixpkgs.nixlore.dev>
In-Reply-To: <521333@nixpkgs.nixlore.dev>
References: <521333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521333#issuecomment-4509144310
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs I would suggest we re-think this package.

If we need to modify, or clean up the main OVMF derivation, let's do so.
