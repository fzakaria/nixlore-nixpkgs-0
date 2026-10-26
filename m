From: "Novuchuu" <Novuchuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rog control center fails to open
Date: Mon, 26 Oct 2026 06:11:59 +0000
Message-ID: <578951.c6409492292@nixpkgs.nixlore.dev>
In-Reply-To: <578951@nixpkgs.nixlore.dev>
References: <578951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578951#issuecomment-6409492292
X-GitHub-Login: Novuchuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont have asus hardware so i cant reproduce exactly
do you think you could run 
`RUST_BACKTRACE=1 rog-control-center` and  `systemctl status asusd`
And show the spots in your configuration file where they are, so i can get a better idea ^_^
