From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 24 Nov 2026 05:05:36 +0000
Message-ID: <513195.c7122616439@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-7122616439
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround for the network plugin issues, I've been using [open-bamboo-networking](https://github.com/ClusterM/open-bamboo-networking) and it's been a better experience than the official one. I have a [gist](https://gist.github.com/prophetofxenu/8a26851fd662e008cabad5411e981777) with the derivation here (full disclosure, it's AI generated but I did hand write detailed instructions on using it at the top.)

That being said, this will all be moot once Orca 2.5 is in nixpkgs because that gives the option of using the open source plugin when you first start it. But I already created the gist, so if you need to print stuff before 2.5 lands, knock yourself out.
