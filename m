From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.1.0 -> 1.2.0-unstable-595.58.03
Date: Thu, 26 Mar 2026 20:45:32 +0000
Message-ID: <498407.rc2997579776@nixpkgs.nixlore.dev>
In-Reply-To: <498407.rc2997541979@nixpkgs.nixlore.dev>
References: <498407@nixpkgs.nixlore.dev> <498407.rc2997541979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498407#discussion_r2997579776
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvibrant/tags.txt b/pkgs/by-name/nv/nvibrant/tags.txt

clone the open-gpu repo and run `git tag --sort v:refname` - order matters for applying the patches one after the other
