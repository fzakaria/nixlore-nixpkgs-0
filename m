From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: fix import error
Date: Thu, 05 Nov 2026 19:18:56 +0000
Message-ID: <580640.c6667030804@nixpkgs.nixlore.dev>
In-Reply-To: <580640@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640#issuecomment-6667030804
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be on your end. `defusedxml` and `colorama` are already a part of the deps in the package. (see line 104 and 106)
