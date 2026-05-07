From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legal status/license compliance of in-tree patch files
Date: Thu, 07 May 2026 18:12:57 +0000
Message-ID: <517706.c4399855328@nixpkgs.nixlore.dev>
In-Reply-To: <517706@nixpkgs.nixlore.dev>
References: <517706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517706#issuecomment-4399855328
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And then there is also the following policy/guideline/... to avoid committing them if possible:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

It's just not always possible because they might need to be customized or it might be something not easily fetchable.
