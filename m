From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdePackages: add signon-plugin-oauth2, signon-ui, signond wrapper, nixos/signond module
Date: Thu, 07 May 2026 09:32:01 +0000
Message-ID: <517355.c4395904658@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355#issuecomment-4395904658
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I will move it into a out-of-tree overlay then, so it does not have to be maintained in nixpkgs. Thank you for confirming! The reson I did not want to use rclone (or other syncing tools), is that I like to use the "virtualized" lazy-loaded folder view in Dolphin, which allows me to browse my (huge) drive, without syncing everything down.

Anyway, closing this in favor of having it out of tree.
