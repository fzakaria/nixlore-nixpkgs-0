From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {encfs, gencfsm}: drop
Date: Fri, 05 Jun 2026 15:25:26 +0000
Message-ID: <528462.c4633066477@nixpkgs.nixlore.dev>
In-Reply-To: <528462@nixpkgs.nixlore.dev>
References: <528462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528462#issuecomment-4633066477
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should be fine to drop encfs, gocryptfs has been default for years now, and people can roll back if they need to migrate an old vault.
