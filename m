From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.18.30 -> 1.18.31
Date: Fri, 18 Sep 2026 10:29:36 +0000
Message-ID: <564320.c5728729608@nixpkgs.nixlore.dev>
In-Reply-To: <564320@nixpkgs.nixlore.dev>
References: <564320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564320#issuecomment-5728729608
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FWIW I'm using .30 successfully, but that's with a custom provider configuration pointing at local litellm, perhaps that makes a difference.
> 
> @graham33 Don't think so tbh. I tried .30 with a custom provider as well, just a remote litellm instance instead of local and the bug persisted.

Actually I just realised I'm using an older Bun, so that's probably the reason.
