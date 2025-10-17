From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Fri, 17 Oct 2025 07:03:16 +0000
Message-ID: <451118.c3414150378@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3414150378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ceph` won't build for me (x86_64), or more precisely the `python3.11-cryptography` build fails two tests and even retrying doesn't seem to help.
