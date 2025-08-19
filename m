From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] influxdb2.libflux: fix build with rust 1.89
Date: Tue, 19 Aug 2025 07:40:04 +0000
Message-ID: <434451.c3199593600@nixpkgs.nixlore.dev>
In-Reply-To: <434451@nixpkgs.nixlore.dev>
References: <434451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434451#issuecomment-3199593600
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI was confused, because `influxdb2.libflux` doesn't exist as an attribute path.
