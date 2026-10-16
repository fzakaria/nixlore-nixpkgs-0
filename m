From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: do not put both static and shared libdir in `zlib.pc`
Date: Fri, 16 Oct 2026 06:51:47 +0000
Message-ID: <574432.c6209861034@nixpkgs.nixlore.dev>
In-Reply-To: <574432@nixpkgs.nixlore.dev>
References: <574432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574432#issuecomment-6209861034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it all works well when `*.a` and `*.so` are put into the same path.  That's normal for almost all distros...
