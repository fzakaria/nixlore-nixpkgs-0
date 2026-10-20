From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Tue, 20 Oct 2026 00:58:11 +0000
Message-ID: <573013.c6280802387@nixpkgs.nixlore.dev>
In-Reply-To: <573013@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#issuecomment-6280802387
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minor, but if you can figure out what exactly is wrong with the latest yarn berry (since it seems like it's a regression that was only introduced in the latest version), you might be able to use a patch alongside nixpkgs' yarn-berry_4, instead of pinning an older version
