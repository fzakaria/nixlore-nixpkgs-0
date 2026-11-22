From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-edit: 0.4.0 -> 0.4.1
Date: Sun, 22 Nov 2026 13:02:07 +0000
Message-ID: <590943.c7079521471@nixpkgs.nixlore.dev>
In-Reply-To: <590943@nixpkgs.nixlore.dev>
References: <590943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590943#issuecomment-7079521471
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @yzhou216, I will check what is going on there. From the logs it seems like a sandbox issue that was already there? I will address it in a separate PR. 

> Nit, non-blocking: rev = "v${finalAttrs.version}" could be tag.

:+1: 

@NixOS/nixpkgs-merge-bot merge
