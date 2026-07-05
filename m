From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 05 Jul 2026 06:29:45 +0000
Message-ID: <498040.c4885097571@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4885097571
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is that `chore: megamerrge` commit is supposed to mean? It doesn't comply with Nixpkgs committing guidelines.

It just a commit that unifies multiple PRs so this one builds, I have sent the commit graph visualization above. I will drop it once dependencies land on staging-next, no need to do that earlier since I would still need rocm PR here
