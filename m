From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse removal blocked by ntfs3g
Date: Fri, 22 May 2026 21:29:13 +0000
Message-ID: <522984.c4522821267@nixpkgs.nixlore.dev>
In-Reply-To: <522984@nixpkgs.nixlore.dev>
References: <522984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522984#issuecomment-4522821267
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to compile ntfs-3g using only `--with-fuse=internal`
