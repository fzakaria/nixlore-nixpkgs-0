From: "brokenpip3" <brokenpip3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix per-arch exec error
Date: Wed, 01 Jul 2026 16:55:36 +0000
Message-ID: <537022.c4857982261@nixpkgs.nixlore.dev>
In-Reply-To: <537022@nixpkgs.nixlore.dev>
References: <537022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537022#issuecomment-4857982261
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be also backported in `26.05` right? 'cause afaik the unittest plugin is atm broken there.
I'm not sure what the correct flow is for the backport, apologies if I'm saying something stupid
