From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fceux{,-qt5}
Date: Tue, 17 Mar 2026 04:35:42 +0000
Message-ID: <500611.c4072280104@nixpkgs.nixlore.dev>
In-Reply-To: <500611@nixpkgs.nixlore.dev>
References: <500611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500611#issuecomment-4072280104
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce this with `nix build .#fceux` on master.

Forgot to mention this. This is only reproducible on stable. I am trying to bisect this right now.
