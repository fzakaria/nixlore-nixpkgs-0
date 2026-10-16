From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] orca-slicer: drop gcc-unwrapped
Date: Fri, 16 Oct 2026 18:37:38 +0000
Message-ID: <574908.r5552181042@nixpkgs.nixlore.dev>
In-Reply-To: <574908@nixpkgs.nixlore.dev>
References: <574908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574908#pullrequestreview-5552181042
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the startup crash on nixpkgs-unstable, but not nixos-26.05. Are we sure this needs/should be backported?
