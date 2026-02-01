From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qidi-studio: init at 2.04.01.11
Date: Sun, 01 Feb 2026 23:58:08 +0000
Message-ID: <481347.rc2752142519@nixpkgs.nixlore.dev>
In-Reply-To: <481347@nixpkgs.nixlore.dev>
References: <481347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481347#discussion_r2752142519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-studio-bin/package.nix b/pkgs/by-name/qi/qidi-studio-bin/package.nix

There is no need to name the package with a -bin suffix if we set meta.sourceProvenance.
