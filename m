From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Fri, 08 May 2026 06:47:43 +0000
Message-ID: <493438.c4404170633@nixpkgs.nixlore.dev>
In-Reply-To: <493438@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#issuecomment-4404170633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `gamescope` also
  https://hydra.nixos.org/build/328381825/nixlog/1/tail
  maintainers: @PedroHLC @Scrumplex @zhaofengli @K900 @Gliczy
  #517752
  
I suppose that in the worst case we could build these with older libinput version, but at least these initial compiler errors look like something which will be easy to patch/backport.
