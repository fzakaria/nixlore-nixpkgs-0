From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lupa: fix lua module
Date: Wed, 29 Apr 2026 22:57:05 +0000
Message-ID: <514692.c4348117163@nixpkgs.nixlore.dev>
In-Reply-To: <514692@nixpkgs.nixlore.dev>
References: <514692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514692#issuecomment-4348117163
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it possible to symlink/copy various lua `.src` to the `third-party` folder? Then we benefit from up-to-date lua while falling back to the vendored ones not distributed by nixpkgs
