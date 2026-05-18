From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Mon, 18 May 2026 08:53:47 +0000
Message-ID: <515877.c4475995254@nixpkgs.nixlore.dev>
In-Reply-To: <515877@nixpkgs.nixlore.dev>
References: <515877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515877#issuecomment-4475995254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bypassed the nixpkgs-vet failure.  `gcc16` and friends shouldn't really be considered as new packages for this purpose.  The diff looks good; I also tested `gcc16` on some C code.
