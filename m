From: "Dramatize2399" <Dramatize2399@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: fusermount not found in $PATH
Date: Sat, 07 Nov 2026 04:25:55 +0000
Message-ID: <582550.c6702224655@nixpkgs.nixlore.dev>
In-Reply-To: <582550@nixpkgs.nixlore.dev>
References: <582550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582550#issuecomment-6702224655
X-GitHub-Login: Dramatize2399
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For go-mtpfs, nixpkgs is building to the v1.0.0 tag, which is older than the fix for this. 
https://github.com/hanwen/go-mtpfs/issues/169
https://github.com/hanwen/go-mtpfs/releases/tag/v1.0.0
