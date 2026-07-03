From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libtmux: 0.59.0 -> 0.60.0
Date: Fri, 03 Jul 2026 18:34:38 +0000
Message-ID: <538181.c4878642142@nixpkgs.nixlore.dev>
In-Reply-To: <538181@nixpkgs.nixlore.dev>
References: <538181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538181#issuecomment-4878642142
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmuxp test failure is expected due to circular dependency on #538180.
