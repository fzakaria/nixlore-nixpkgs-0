From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-macport: patch CVE-2026-108976
Date: Wed, 14 Oct 2026 13:14:02 +0000
Message-ID: <573469.rc4271229198@nixpkgs.nixlore.dev>
In-Reply-To: <573469.patch.b9cb25e75aa4@nixpkgs.nixlore.dev>
References: <573469@nixpkgs.nixlore.dev> <573469.patch.b9cb25e75aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573469#discussion_r4271229198
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix

This new patch has be applied after `CVE-2026-79992.patch`.  Generally, I think it is a good idea to append new patches to the patch list instead of inserting them randomly.
