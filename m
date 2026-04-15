From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Wed, 15 Apr 2026 12:13:02 +0000
Message-ID: <479811.c4251873257@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-4251873257
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, version 5.0.0 has started vendoring its dependencies in-tree. This allowed me to fix this issue quite easily: https://github.com/dtomvan/nur-packages/commit/cf1abb6d749b27e24839ff4aa574cdc89f3c73e6

Ergo, no need to give up yet 😅 I am also willing to make the PR if you'd rather not spend your time on this anymore.
