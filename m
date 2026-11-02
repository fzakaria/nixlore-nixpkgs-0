From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imgui: 1.91.4 -> 1.93.0, imtui: patch, dartsim: 6.15.0 -> 6.20.3
Date: Mon, 02 Nov 2026 10:38:16 +0000
Message-ID: <582140.c6575049311@nixpkgs.nixlore.dev>
In-Reply-To: <582140@nixpkgs.nixlore.dev>
References: <582140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582140#issuecomment-6575049311
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jemand771, @arntanguy: is this OK for you ?

Yes, I can confirm that my current use-case (upcoming PR bringing in the magnum graphics engine) works against it. It depends on imgui and needs dartsim to build with c++20 which is now the case :thumbsup:
