From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.system76{,-io}: install modules through modules_install
Date: Tue, 20 Oct 2026 17:25:42 +0000
Message-ID: <575724.c6296936525@nixpkgs.nixlore.dev>
In-Reply-To: <575724@nixpkgs.nixlore.dev>
References: <575724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575724#issuecomment-6296936525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure only happens on unstable because of changes in the general kernel module infrastructure to support reproducible signing.
