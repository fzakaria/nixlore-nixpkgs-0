From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf-git-sh: support custom runtime providers for bat and fzf
Date: Mon, 01 Jun 2026 19:27:52 +0000
Message-ID: <521555.c4595793373@nixpkgs.nixlore.dev>
In-Reply-To: <521555@nixpkgs.nixlore.dev>
References: <521555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521555#issuecomment-4595793373
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the delay in replying

yes i used AI to help research generate the issue. I did review and edit, but forgot to add disclosure.

on the actual substance of the issue - revisiting the idea again, I agree this is probably not the right approach 

I think a better alternative that still captures the issue intent (use local bat and fzf) could be an unwrapped fzf-git-sh, same as other nixpkgs.

if that's also not a good option though, I'm fine closing this
