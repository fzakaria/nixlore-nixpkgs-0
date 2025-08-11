From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: remove PCRE, m4 and debugpy dependencies
Date: Mon, 11 Aug 2025 13:29:20 +0000
Message-ID: <432441.c3174855973@nixpkgs.nixlore.dev>
In-Reply-To: <432441@nixpkgs.nixlore.dev>
References: <432441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432441#issuecomment-3174855973
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To keep the commits history tidy, reserving only one commit `far2l: remove PCRE, m4 and debugpy dependencies` maybe more acceptable.
> 
> It seems not possible without reopening mr after resseting and recreating changes. Is it really so important, is it is mr between branches?

Well, just a habit. And there is no need to reopen ur pr, and such more ways can be taken to make, for example, git soft reset and stash, fetch, stash pop, then force push. As the pr source repo updated, this pr source will follow it. Just merge 2 commits' diff into one commit can do, then there is only one too.
