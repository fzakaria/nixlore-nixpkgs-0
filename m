From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-desktop: 6.8.2 -> 6.9.3, _64gram: 1.2.2 -> 1.2.5
Date: Tue, 16 Jun 2026 00:13:56 +0000
Message-ID: <530553.c4713606284@nixpkgs.nixlore.dev>
In-Reply-To: <530553@nixpkgs.nixlore.dev>
References: <530553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530553#issuecomment-4713606284
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverting [972f98b](https://github.com/NixOS/nixpkgs/commit/972f98b1b374b41b3bde77cae0db073627e02ce9) fixes tdesktop, but breaks 64gram...

Fixed by using minizip-ng-compat
