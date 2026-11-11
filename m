From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsync: fix pkgsStatic build
Date: Wed, 11 Nov 2026 09:39:26 +0000
Message-ID: <586590.c6792423208@nixpkgs.nixlore.dev>
In-Reply-To: <586590@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590#issuecomment-6792423208
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `rsync` build on aarch64-darwin for me.  (tested on this commit and the merge base)
