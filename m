From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqb: 2.0.8 -> 2.0.9, modernize, fixes hash mismatch
Date: Thu, 11 Dec 2025 11:15:07 +0000
Message-ID: <468102.c3641431955@nixpkgs.nixlore.dev>
In-Reply-To: <468102@nixpkgs.nixlore.dev>
References: <468102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468102#issuecomment-3641431955
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one `$Format` in there: https://github.com/ClusterLabs/libqb/blob/e8dc81b6e8883f2d1916ac066c62e8a3d3353dc9/configure.ac#L834 .
