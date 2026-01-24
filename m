From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.mediawiki.postgresql
Date: Sat, 24 Jan 2026 06:35:07 +0000
Message-ID: <480903.c3793972696@nixpkgs.nixlore.dev>
In-Reply-To: <480903@nixpkgs.nixlore.dev>
References: <480903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480903#issuecomment-3793972696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Send upstream:
 
* https://gerrit.wikimedia.org/r/c/mediawiki/core/+/1231289 - PostgresInstaller: Handle null password in openConnectionToAnyDB
* https://gerrit.wikimedia.org/r/c/mediawiki/core/+/1231290 - migrateLinksTable: Fix categorylinks migration with literal namespace
