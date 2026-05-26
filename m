From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: drop
Date: Tue, 26 May 2026 20:43:48 +0000
Message-ID: <523688.c4548653387@nixpkgs.nixlore.dev>
In-Reply-To: <523688@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688#issuecomment-4548653387
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please advise what to do here, I could not get it to work:

Maybe `keep."$J2CLI_PROGRAM" = true;`?
