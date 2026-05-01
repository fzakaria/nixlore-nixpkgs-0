From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: 2.6.1 -> 2.6.4
Date: Fri, 01 May 2026 07:00:01 +0000
Message-ID: <515195.c4358245222@nixpkgs.nixlore.dev>
In-Reply-To: <515195@nixpkgs.nixlore.dev>
References: <515195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515195#issuecomment-4358245222
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, not sure 2.6.4 is standard published version. Not on https://github.com/Lightning-AI/pytorch-lightning/releases or PyPI and the GHSA says they recommend 2.6.1.
> 
> My guess is that they re-tagged the 2.6.1 commit as 2.6.4 so that people could "upgrade" to a safe version. I think it's ok to do so.

They indeed point to the same commit, screenshot in https://github.com/NixOS/nixpkgs/pull/515195#issuecomment-4356362429 and https://github.com/Lightning-AI/pytorch-lightning/tags confirms.
