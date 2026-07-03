From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lokinet: fix build, 0.9.13 -> 0.9.14
Date: Fri, 03 Jul 2026 18:35:54 +0000
Message-ID: <518187.c4878649829@nixpkgs.nixlore.dev>
In-Reply-To: <518187@nixpkgs.nixlore.dev>
References: <518187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518187#issuecomment-4878649829
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this use of `substituteInPlace` is quite excessive. Could this be made into a patch? Can it be submitted upstream?
