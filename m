From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.{kfilemetadata,kio-extras,kio-extras-kf5}: add dev output to stop propagating libappimage dev outputs
Date: Mon, 25 May 2026 20:30:35 +0000
Message-ID: <523499.c4537047020@nixpkgs.nixlore.dev>
In-Reply-To: <523499@nixpkgs.nixlore.dev>
References: <523499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523499#issuecomment-4537047020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't really work and is the wrong approach. Oversight on my side... Going to replace this PR with one that adds a dev output to libappimage.
