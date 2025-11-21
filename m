From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Fri, 21 Nov 2025 19:58:36 +0000
Message-ID: <463538.c3564412920@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538#issuecomment-3564412920
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you have a bad rebase as it's picking up changes to #461021 (unmerged).
> 
> If you haven't met the `jujutsu` vcs (which can use git as its backend storage), it can make your life easier. https://github.com/jj-vcs/jj

Thanks, but this was intentional to make it easier to test the changes made in this PR on top of #461021 while #461021 was unmerged (and this PR was a draft anyway).
