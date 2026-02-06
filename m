From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpredict-unstable: 2.2.1-unstable-2025-09-20 -> 2.5.1-unstable-2026-04-09
Date: Fri, 06 Feb 2026 05:49:41 +0000
Message-ID: <475281.c3858167808@nixpkgs.nixlore.dev>
In-Reply-To: <475281@nixpkgs.nixlore.dev>
References: <475281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475281#issuecomment-3858167808
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there are now significant changes between stable and the development branch again (goocanvas is dropped), I'll probably open a PR updating both gpredict and gpredict-unstable, as I would like to try the gpredict version that doesn't use goocanvas to make sure that it works (part of the motivation for keeping `-unstable` packages is that it ensures that changes to the build are kept track of over time as development continues).
