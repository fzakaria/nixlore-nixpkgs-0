From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Fri, 29 May 2026 10:23:04 +0000
Message-ID: <525323.c4573843755@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4573843755
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What will happen to projects building with Coq? Are Coq binaries still supported in the `rocq` lang mode or does it only support Rocq? Because if that's the latter, then we might have to keep an earlier version of Dune, such as 2.23.1, just for these projects (until we remove Coq support from nixpkgs).
