From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: If prefix/suffix already exists, remove the original
Date: Tue, 02 Dec 2025 10:04:27 +0000
Message-ID: <451031.c3601215024@nixpkgs.nixlore.dev>
In-Reply-To: <451031@nixpkgs.nixlore.dev>
References: <451031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451031#issuecomment-3601215024
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small note about the EA App, the latest version of Wine [intentionally doesn't import some environment variables](https://gitlab.winehq.org/wine/wine/-/merge_requests/9461) in order to dampen the issue. But everything else still stands.
