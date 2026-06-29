From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.14.1 -> 4.18.0
Date: Mon, 29 Jun 2026 16:09:15 +0000
Message-ID: <524710.c4834607027@nixpkgs.nixlore.dev>
In-Reply-To: <524710@nixpkgs.nixlore.dev>
References: <524710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524710#issuecomment-4834607027
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind opening a PR for that?

I don't mind opening a PR. But I do mind spending 4 days again ensuring nothing broke (this time also hopefully ensuring update scripts don't break) only for upstream to bump the metadata version again. Let me figure out a more resilient way to be able to update Yarn with minimal effort in case they pull this stunt again.
