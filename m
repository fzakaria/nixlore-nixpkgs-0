From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set pname
Date: Wed, 04 Feb 2026 15:37:08 +0000
Message-ID: <486378.c3848170867@nixpkgs.nixlore.dev>
In-Reply-To: <486378@nixpkgs.nixlore.dev>
References: <486378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486378#issuecomment-3848170867
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read our package naming [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) correctly then yes it should be `php` and not `php-with-extensions` for `pname` as that's the upstream name for this package.
