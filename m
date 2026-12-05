From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Sat, 05 Dec 2026 21:42:27 +0000
Message-ID: <596128.c7445923981@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7445923981
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I merged all the backports except `age`. I'm willing to proceed there if we're comfortable accepting the tpm plugin can be broken on stable.

I think we're fine with that (at leat I'm not aware of any objections so far). #598110 should also get backported then.
