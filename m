From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_10.vmr: fix build on bash 5.3
Date: Thu, 07 Aug 2025 10:23:28 +0000
Message-ID: <431056.c3163483710@nixpkgs.nixlore.dev>
In-Reply-To: <431056@nixpkgs.nixlore.dev>
References: <431056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431056#issuecomment-3163483710
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is somehow segfaulting for me

Interesting.  That sounds like the same thing as https://github.com/NixOS/nixpkgs/issues/430989#issuecomment-3157180482

Issue at #431811
