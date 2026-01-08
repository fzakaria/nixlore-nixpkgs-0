From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: fixup build on aarch64-darwin
Date: Thu, 08 Jan 2026 07:02:35 +0000
Message-ID: <477982.c3722380898@nixpkgs.nixlore.dev>
In-Reply-To: <477982@nixpkgs.nixlore.dev>
References: <477982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477982#issuecomment-3722380898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that on 25.11 this does fix the patch+configure phases for gcc14.cc and gfortran14.cc on aarch64-darwin.
