From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Wed, 24 Jun 2026 11:35:24 +0000
Message-ID: <453557.c4788798716@nixpkgs.nixlore.dev>
In-Reply-To: <453557@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#issuecomment-4788798716
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shall we merge this?

I think it is time. I am not fully confident in the mutable users parts, but upstream introduced a testing pipeline and immutable users have been running stable on my systems for a while now. I may have overlooked something, but considering this is opt-in i think it is fine to fix issues later as they are found.
