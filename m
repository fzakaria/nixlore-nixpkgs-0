From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: plugin wasmPath persists a Nix store path in the DB, breaking immich-core after upgrade
Date: Thu, 28 May 2026 13:39:42 +0000
Message-ID: <524881.c4564540188@nixpkgs.nixlore.dev>
In-Reply-To: <524881@nixpkgs.nixlore.dev>
References: <524881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524881#issuecomment-4564540188
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked much into it yet, but I wonder if this is something we could coordinate with upstream (e.g. add an env variable or setting to refresh the path on startup)
