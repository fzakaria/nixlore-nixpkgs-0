From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Wed, 05 Nov 2025 21:45:39 +0000
Message-ID: <458150.c3493636923@nixpkgs.nixlore.dev>
In-Reply-To: <458150@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#issuecomment-3493636923
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you cite an out-of-tree user that was broken?

Issue oxalica/rust-overlay#239 reports the breakage, and PR oxalica/rust-overlay#241 fixes/works around it.
