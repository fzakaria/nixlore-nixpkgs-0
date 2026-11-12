From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlcxx: fix build
Date: Thu, 12 Nov 2026 16:18:44 +0000
Message-ID: <587152.c6829183336@nixpkgs.nixlore.dev>
In-Reply-To: <587152@nixpkgs.nixlore.dev>
References: <587152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587152#issuecomment-6829183336
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a leaf package that hasn't been updated [upstream](https://sourceforge.net/projects/htmlcxx/) since 2018. There is [a crash report](https://sourceforge.net/p/htmlcxx/bugs/20/) from 2023 that hasn't been addressed. Should we just drop this?
