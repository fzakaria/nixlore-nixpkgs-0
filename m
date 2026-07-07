From: "Summanis" <Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nct6687d: 0-unstable-2026-03-13 -> 0-unstable-2026-08-08
Date: Tue, 07 Jul 2026 04:18:40 +0000
Message-ID: <522461.c4900071009@nixpkgs.nixlore.dev>
In-Reply-To: <522461@nixpkgs.nixlore.dev>
References: <522461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522461#issuecomment-4900071009
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newer commit at `cd735225a95e04dda3e2befd94ba77e1f7609dcc` fixes building with kernel >= 7.2 as strncpy is removed.
