From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] pixel2svg: fix build, modernise, move to by-name
Date: Tue, 10 Feb 2026 00:33:12 +0000
Message-ID: <488903.c3874646609@nixpkgs.nixlore.dev>
In-Reply-To: <488903@nixpkgs.nixlore.dev>
References: <488903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488903#issuecomment-3874646609
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be failing due to fixed-point eval for Python packages not existing on release-25.11?
