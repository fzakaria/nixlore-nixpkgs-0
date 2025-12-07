From: "Naraenda" <Naraenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 07 Dec 2025 01:22:35 +0000
Message-ID: <459868.c3621458586@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-3621458586
X-GitHub-Login: Naraenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent changes in the `.csproj`-files made the post-fixup much easier. Also the trainer/callibration tool should be fetched from the other repositories. I'm currently just fetching latest release (like what baballonia does in CI). [You can see the out-of-tree package I wrote for it.](https://github.com/Naraenda/nix-config/blob/develop/pkgs/baballonia-git/default.nix)
