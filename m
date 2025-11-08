From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomq: 0.23.6 -> 0.24.5
Date: Sat, 08 Nov 2025 09:56:58 +0000
Message-ID: <454642.c3506339254@nixpkgs.nixlore.dev>
In-Reply-To: <454642@nixpkgs.nixlore.dev>
References: <454642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454642#issuecomment-3506339254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this fixes `nanomq` build, `nanomq.tests` are broken, as [noticed by CI](https://github.com/NixOS/nixpkgs/pull/454642/checks?check_run_id=54207989817).
