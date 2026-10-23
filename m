From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trgui-ng: fix build on darwin
Date: Fri, 23 Oct 2026 14:32:27 +0000
Message-ID: <575722.c6367321067@nixpkgs.nixlore.dev>
In-Reply-To: <575722@nixpkgs.nixlore.dev>
References: <575722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575722#issuecomment-6367321067
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you [read it](https://github.com/NixOS/nixpkgs/blob/3eae6a1d68fcffcdf878a68ae7ef5bf8baa22dba/CONTRIBUTING.md#automationai-policy)?

Not trying to sound harsh, but your commit is failing the most basic requirement in it:

> In the case of LLM‐based AI tooling used for commits, this must be in the form of an Assisted-by: Git commit trailer, including at least the tool name and the primary model name and version used for the contribution. A Co-authored-by: trailer does not satisfy this policy.

I'd invite you to read it thoroughly, and integrate it.
