From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2-data: sshd.service -> sshd-keygen.service
Date: Sat, 20 Sep 2025 08:39:53 +0000
Message-ID: <444040.c3314809807@nixpkgs.nixlore.dev>
In-Reply-To: <444040@nixpkgs.nixlore.dev>
References: <444040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3314809807
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to care for it personally, only accept that others do. We still use it at my company to manage a fleet of EC2, GCE and bare metal machines, and I'm trying to fix any showstopping issues I come across.

While NixOps clearly is in limbo, and has been for years, it isn't officially abandoned. It's marked as "in low-maintenance mode" and still resides under the NixOS GitHub org. Version 4 is in active development, and probably what we'll move to when it's mature enough.
