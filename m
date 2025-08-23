From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 10:09:03 +0000
Message-ID: <432251.c3216662769@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216662769
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically there is also a possibility of just adding another patch to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gd/gdm/fix-paths.patch
