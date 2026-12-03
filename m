From: "tfrancisl" <tfrancisl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvdriver: init at 0.2.0
Date: Thu, 03 Dec 2026 05:57:49 +0000
Message-ID: <596640.c7369302892@nixpkgs.nixlore.dev>
In-Reply-To: <596640@nixpkgs.nixlore.dev>
References: <596640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596640#issuecomment-7369302892
X-GitHub-Login: tfrancisl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least, a vibe slopped mess like this does not belong under `linuxPackages`. If you want this project to have a nix expression though, probably just define it in the project's repo as a non-flake or flake, as you desire.
