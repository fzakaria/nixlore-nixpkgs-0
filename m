From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bytecode: 0.19.0 -> 0.19.1
Date: Tue, 03 Nov 2026 23:33:03 +0000
Message-ID: <572783.c6618208322@nixpkgs.nixlore.dev>
In-Reply-To: <572783@nixpkgs.nixlore.dev>
References: <572783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572783#issuecomment-6618208322
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin fails because python3.13-pyqtgraph / python3.13-pyqt6 doesn't build, so that's outside the scope for this PR
