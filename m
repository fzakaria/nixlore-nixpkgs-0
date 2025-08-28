From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.5.2 -> 9.6.0
Date: Thu, 28 Aug 2025 05:38:08 +0000
Message-ID: <434161.c3231967369@nixpkgs.nixlore.dev>
In-Reply-To: <434161@nixpkgs.nixlore.dev>
References: <434161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434161#issuecomment-3231967369
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, this broke the `.override { enableAll = true; }` build again which I need. I've opened #437787.
