From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Sat, 30 May 2026 17:54:30 +0000
Message-ID: <525323.c4583613363@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4583613363
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 Those projects will no longer build. Keeping an older version of dune only for Coq in nixpkgs seems sensible. On the other hand, we could just drop all of Coq now, there are older versions of `nixpkgs` people can use if they are still interested in using it.
