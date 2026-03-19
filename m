From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydal: 20260216.1 -> 20260313.1
Date: Thu, 19 Mar 2026 20:22:33 +0000
Message-ID: <501382.c4093073594@nixpkgs.nixlore.dev>
In-Reply-To: <501382@nixpkgs.nixlore.dev>
References: <501382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501382#issuecomment-4093073594
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything specific I should be additionally checking for these automated update PRs?

Check the upstream diff to see if there are any packaging related changes. e.g. added dependencies.

Diff: https://github.com/web2py/pydal/compare/v20260216.1...v20260313.1
