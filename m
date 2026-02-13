From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstableGitUpdater: pass --print-changes to update-source-version
Date: Fri, 13 Feb 2026 09:14:32 +0000
Message-ID: <490004.rc2803125700@nixpkgs.nixlore.dev>
In-Reply-To: <490004.patch.ca16356ce81b@nixpkgs.nixlore.dev>
References: <490004@nixpkgs.nixlore.dev> <490004.patch.ca16356ce81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490004#discussion_r2803125700
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix

There are at least some more stdout printers. Also possibly the git commands.
