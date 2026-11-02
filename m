From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lidarr: 3.1.0.4875 -> 3.1.6.5079, clean up, add connor-grady as maintainer
Date: Mon, 02 Nov 2026 18:08:49 +0000
Message-ID: <581035.c6584597700@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035#issuecomment-6584597700
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the failure on `aarch64-linux` was just because the runner doesn't have `kvm` support.
