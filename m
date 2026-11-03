From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: 2.1.7 -> 2.1.8
Date: Tue, 03 Nov 2026 23:28:11 +0000
Message-ID: <535816.c6618129759@nixpkgs.nixlore.dev>
In-Reply-To: <535816@nixpkgs.nixlore.dev>
References: <535816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535816#issuecomment-6618129759
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failure on aarch64-darwin is because `python3.14-pyqtgraph` failed to build, so that's outside the scope of this PR
