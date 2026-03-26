From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfslicer
Date: Thu, 26 Mar 2026 17:44:11 +0000
Message-ID: <503771.c4136932061@nixpkgs.nixlore.dev>
In-Reply-To: <503771@nixpkgs.nixlore.dev>
References: <503771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503771#issuecomment-4136932061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, you're welcome to write a patch that e.g. symlinks newer versions of fmt and range-v3, just like Arch Linux does: https://gitlab.archlinux.org/archlinux/packaging/packages/pdfslicer/-/blob/main/PKGBUILD?ref_type=heads#L43-47
