From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Mon, 12 Oct 2026 20:41:06 +0000
Message-ID: <568049.c6132248049@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#issuecomment-6132248049
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From talking to @atemu on matrix, I think I might want to rephrase the documentation to make explicit that one should always use the AND/OR/WITH/PLUS operators, and that the list form is deprecated.
Right now this PR says that the list should be used when different files have different licenses.
