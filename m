From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] apache-orc: 2.2.1 -> 2.3.0, fix build with protobuf 34
Date: Sun, 15 Mar 2026 06:45:40 +0000
Message-ID: <499475.c4062401338@nixpkgs.nixlore.dev>
In-Reply-To: <499475@nixpkgs.nixlore.dev>
References: <499475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499475#issuecomment-4062401338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly believe that this kind of warnings should not stop *distro* builds.  They should be hard errors only in upstream builds.
