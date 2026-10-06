From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mozc: replace UT merger and update dictionaries
Date: Tue, 06 Oct 2026 11:34:23 +0000
Message-ID: <570751.rc4194742945@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751#discussion_r4194742945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/merge-dictionaries.py b/pkgs/by-name/mo/mozc/merge-dictionaries.py
> @@ -0,0 +1,140 @@
> +# SPDX-License-Identifier: Apache-2.0
> +# Adapted from merge-ut-dictionaries by UTUMI Hirosi
> +# https://github.com/utuhiro78/merge-ut-dictionaries/blob/main/src/merge/merge_dictionaries.py

Please fetch that and if necessary apply a patch to it.
