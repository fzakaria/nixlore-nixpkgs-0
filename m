From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 6.5.2 -> 7.0.0
Date: Fri, 06 Mar 2026 15:17:31 +0000
Message-ID: <497156.c4012350635@nixpkgs.nixlore.dev>
In-Reply-To: <497156@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156#issuecomment-4012350635
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully upgraded an instance (≈400 users) to this PR. The database was automatically migrated without any issues and the health check is green.
