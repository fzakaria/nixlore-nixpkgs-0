From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neve: init at 3.0.0
Date: Sun, 12 Jul 2026 13:04:42 +0000
Message-ID: <510298.c4951280507@nixpkgs.nixlore.dev>
In-Reply-To: <510298@nixpkgs.nixlore.dev>
References: <510298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510298#issuecomment-4951280507
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't think vendoring openssl is a good idea. Please adjust the package to use the system openssl instead
