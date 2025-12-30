From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpredict-unstable: 2.2.1-unstable-2025-09-20 -> 2.5.1-unstable-2026-04-09
Date: Tue, 30 Dec 2025 20:13:22 +0000
Message-ID: <475281.c3700420776@nixpkgs.nixlore.dev>
In-Reply-To: <475281@nixpkgs.nixlore.dev>
References: <475281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475281#issuecomment-3700420776
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now there is an up-to-date stable version. I.e. we could remove the unstable version.

We could, but I don't see a compelling reason other than "right now it builds to the same thing as stable gpredict", but removal has the aforementioned downsides, as well as one I just thought of in the form of it breaks peoples' configs. I'm happy to continue to maintain `gpredict-unstable`.
