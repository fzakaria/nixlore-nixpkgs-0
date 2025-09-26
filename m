From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: fix tests on pkgsMusl.pkgsLLVM
Date: Fri, 26 Sep 2025 20:39:16 +0000
Message-ID: <446393.c3340462581@nixpkgs.nixlore.dev>
In-Reply-To: <446393@nixpkgs.nixlore.dev>
References: <446393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446393#issuecomment-3340462581
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We surely don't want a stdenv rebuild on `staging-next` right now.
