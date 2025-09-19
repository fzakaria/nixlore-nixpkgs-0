From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.19.0 -> 0.26.0
Date: Fri, 19 Sep 2025 19:08:16 +0000
Message-ID: <444229.c3313470545@nixpkgs.nixlore.dev>
In-Reply-To: <444229@nixpkgs.nixlore.dev>
References: <444229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444229#issuecomment-3313470545
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Can you change : `rev = "v${finalAttrs.version}";` -> `tag = "v${finalAttrs.version}";` ?

Best Regards
