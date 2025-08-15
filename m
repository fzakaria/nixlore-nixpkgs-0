From: "k2on" <k2on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Fri, 15 Aug 2025 15:20:53 +0000
Message-ID: <433873.c3191773845@nixpkgs.nixlore.dev>
In-Reply-To: <433873@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#issuecomment-3191773845
X-GitHub-Login: k2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I am not sure why their package uses a fork of the litestream program. I am just following what their [Dockerfile](https://github.com/rocicorp/mono/blob/main/packages/zero/Dockerfile) is doing. Maybe I could make a litestream-rocicorp package.
