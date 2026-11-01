From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 14:48:34 +0000
Message-ID: <524420.c6559516837@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-6559516837
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After that changes I think its good enough for merging.
Next great steps will be:
- oci-backend option to switch between podman and docker
- postgresql support
- an createLocalNode option or something like that to simple create a local node
