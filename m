From: "wra-bradshaw" <wra-bradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container: won't start
Date: Sun, 28 Sep 2025 07:11:34 +0000
Message-ID: <445648.c3342435611@nixpkgs.nixlore.dev>
In-Reply-To: <445648@nixpkgs.nixlore.dev>
References: <445648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445648#issuecomment-3342435611
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xiaoxiangmoe not sure if you want to weigh in here. I don't think this is actually a problem with the packaging of `container`. It is just a package that requires some extra installation. Perhaps a nix-darwin module could be created?
In which case this issue can be closed
