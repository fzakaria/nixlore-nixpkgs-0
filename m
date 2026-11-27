From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cinnamon: register cinnamon packages for dbus
Date: Fri, 27 Nov 2026 01:52:53 +0000
Message-ID: <585512.c7207651023@nixpkgs.nixlore.dev>
In-Reply-To: <585512@nixpkgs.nixlore.dev>
References: <585512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585512#issuecomment-7207651023
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixosTests.cinnamon times out in the slick-greeter subtest

This is [fixed](https://hydra.nixos.org/job/nixos/unstable/nixos.tests.cinnamon.x86_64-linux). Passes for me after rebasing.
