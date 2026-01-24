From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.triton-bin: fails to find /sbin/ldconfig, torch.compile doesn't work for torch-bin as a result
Date: Sat, 24 Jan 2026 13:48:37 +0000
Message-ID: <426296.c3794664116@nixpkgs.nixlore.dev>
In-Reply-To: <426296@nixpkgs.nixlore.dev>
References: <426296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426296#issuecomment-3794664116
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue too and setting the environment variable works. @basnijholt  are you going to PR that commit? It says "This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository."
