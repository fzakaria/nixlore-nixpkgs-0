From: "tobil4sk" <tobil4sk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.luv: 0.5.12 -> 0.5.14
Date: Thu, 09 Apr 2026 12:09:00 +0000
Message-ID: <503553.c4214086042@nixpkgs.nixlore.dev>
In-Reply-To: <503553@nixpkgs.nixlore.dev>
References: <503553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503553#issuecomment-4214086042
X-GitHub-Login: tobil4sk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no need to duplicate the file

@vbgl I've merged the two files together in the latest push

> Also, while you are at it, you may want to clean a bit the derivation

I've added the suggested cleanup and removed the deprecated `--replace` flag, let me know if anything else can be fixed
