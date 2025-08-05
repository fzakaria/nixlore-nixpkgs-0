From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jalv-qt: move override out of top-level to reduce thunks
Date: Tue, 05 Aug 2025 21:44:15 +0000
Message-ID: <431187.c3156742595@nixpkgs.nixlore.dev>
In-Reply-To: <431187@nixpkgs.nixlore.dev>
References: <431187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431187#issuecomment-3156742595
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe consider a treewide pr to move override to by-name? (To avoid opening many pr, and make it in one go)
