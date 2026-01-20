From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 18:32:36 +0000
Message-ID: <481916.c3774359607@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#issuecomment-3774359607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.django_5_2.aarch64-darwin/all?page=1

I'm not sure why we need so much patching on Django. Does the build really fail that hard on Python 3.11 compared to 3.13.?
