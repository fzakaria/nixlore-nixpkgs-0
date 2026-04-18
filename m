From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-fonts: split into individual font packages
Date: Sat, 18 Apr 2026 10:59:54 +0000
Message-ID: <511127.c4273494327@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127#issuecomment-4273494327
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thought about the `google-fonts` package always was that it is a collection which you install to get a large base set of fonts to work with, and that if you want the individual fonts you use the upstream package where `google-fonts` aggregated them from, eg. `ubuntu-sans` for the ubuntu font.
