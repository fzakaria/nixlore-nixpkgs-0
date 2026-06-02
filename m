From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.trsfile: init at 2.2.5
Date: Tue, 02 Jun 2026 11:05:49 +0000
Message-ID: <527071.c4601753816@nixpkgs.nixlore.dev>
In-Reply-To: <527071@nixpkgs.nixlore.dev>
References: <527071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527071#issuecomment-4601753816
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MachXNU please change commit order, otherwise maintainer entry is being referenced before it was commited, also commit message should refernce attribute name, `mach` not `MachXNU`
