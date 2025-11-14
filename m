From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.python-jsonrpc-server: drop"
Date: Fri, 14 Nov 2025 15:14:27 +0000
Message-ID: <461423.c3533236759@nixpkgs.nixlore.dev>
In-Reply-To: <461423@nixpkgs.nixlore.dev>
References: <461423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461423#issuecomment-3533236759
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought I'd give my two cents, if @Lillecarl believes it has a usecase, maybe we jumped the gun on thinking there is none. Was there something you are trying to package which uses this as a dependency? 

Also, traditionally, if no maintainer can be found, one is asked to add themselves as a maintainer. So in this case where no maintainer wants to step up, you'd have to assign yourself before merging this. 

If you resolve those two points then we can start the discussion of whether to reopen this. Otherwise, it will indefinitely remain closed.
