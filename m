From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: drop sphinx
Date: Sun, 21 Dec 2025 23:28:05 +0000
Message-ID: <472811.r3602070894@nixpkgs.nixlore.dev>
In-Reply-To: <472811@nixpkgs.nixlore.dev>
References: <472811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472811#pullrequestreview-3602070894
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Team was added in eb89e048138ad9ceeb6bfea48ca542556166aa2c in 2022, has been empty since cf6c96533bb52f6cd33651257a232269c48cd167 from 2½ years ago, and never had more than one member; I think safe to drop it and it can be reformed at a later date if there’s motivation for it. Sphinx mostly seems to be an unwanted burden of the Python package set maintainers in practice.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
