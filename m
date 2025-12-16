From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: split unwrapped package, prepare for qt6 build
Date: Tue, 16 Dec 2025 11:51:41 +0000
Message-ID: <471324.r3582700624@nixpkgs.nixlore.dev>
In-Reply-To: <471324@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324#pullrequestreview-3582700624
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I noticed is that people who use `krita.unwrapped` will need to use `krita.krita-unwrapped`

https://github.com/search?q=lang%3Anix+krita.unwrapped&type=code

otherwise LGTM
