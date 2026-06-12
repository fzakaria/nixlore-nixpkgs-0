From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia: init at 4.7.7-unstable-2026-06-11
Date: Fri, 12 Jun 2026 19:53:19 +0000
Message-ID: <530804.c4694780098@nixpkgs.nixlore.dev>
In-Reply-To: <530804@nixpkgs.nixlore.dev>
References: <530804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530804#issuecomment-4694780098
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, this kinda depends on if this is going to be a separate package from nocalia-shell or if this will replace noctalia-shell.
the former wouldn't need a warning; the latter would have noctalia-shell be an alias to noctalia with said warning.
