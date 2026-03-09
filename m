From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/amnezia-vpn: incorrect icon path
Date: Mon, 09 Mar 2026 16:27:40 +0000
Message-ID: <498270.c4025028530@nixpkgs.nixlore.dev>
In-Reply-To: <498270@nixpkgs.nixlore.dev>
References: <498270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498270#issuecomment-4025028530
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
The issue has existed since [this](https://github.com/NixOS/nixpkgs/commit/6c9cb4ea29d06c706aac0a5ff98d490d27d3bbf7) commit and fixed in [this](https://github.com/NixOS/nixpkgs/commit/d2fc6631210277dbefad39a2bf2e1d875a3c9c7d#diff-07a2b76c6178fadefd425e1e9599000d324b75530e2eef8dd9aa4f499bb61f6aR98) commit. The fix is already in the master branch and should reach the unstable channel in a couple of days.
