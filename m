From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] simpledbus: 0.10.4 -> 0.11.0, simplebluez: 0.7.3 -> 0.11.0, zmkbatx: fix build
Date: Tue, 17 Feb 2026 21:05:58 +0000
Message-ID: <486879.c3917088356@nixpkgs.nixlore.dev>
In-Reply-To: <486879@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879#issuecomment-3917088356
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've requested a review from you because of #489658 which is related. Thank you 🥺

PS: however I just found out that the new license is marked `unfree` now, so `zmkBATx` will not be cached now...this is probably a broader topic that shouldn't be discussed here i.e. if arbitrary not building packages under this kind of "quasi-free" licenses in hydra is a always a good idea.
