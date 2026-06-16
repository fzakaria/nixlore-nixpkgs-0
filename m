From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.parsedmarc: 9.6.0 -> 10.1.1
Date: Tue, 16 Jun 2026 06:04:28 +0000
Message-ID: <532120.c4715482661@nixpkgs.nixlore.dev>
In-Reply-To: <532120@nixpkgs.nixlore.dev>
References: <532120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532120#issuecomment-4715482661
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nvm. I just noticed that the `parsedmarc` v10.1.1 release was cut recently and *includes* the `kafka-python-ng` -> `kafka-python` migration. I thought we did that as a separate hotfix.
