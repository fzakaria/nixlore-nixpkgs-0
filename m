From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: yet more `ld64` hardening workarounds
Date: Fri, 03 Jul 2026 16:38:58 +0000
Message-ID: <538151.c4878080961@nixpkgs.nixlore.dev>
In-Reply-To: <538151@nixpkgs.nixlore.dev>
References: <538151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538151#issuecomment-4878080961
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing in the individual packages, I think, i.e. these commits will get reverted.

I see. Can we spot the changes made in `staging` that fix the issues in these individual packages? I just want to track that broad fix via https://nixpkgs-tracker.ocfox.me/ so I'll know when to remove them the time comes. (I'm also curios what issue was that exactly and what was its fix).
