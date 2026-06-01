From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonDocs: init at 3.14, drop 3.10
Date: Mon, 01 Jun 2026 00:12:03 +0000
Message-ID: <526551.c4588654955@nixpkgs.nixlore.dev>
In-Reply-To: <526551@nixpkgs.nixlore.dev>
References: <526551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526551#issuecomment-4588654955
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Can you explain why we need this? Also empty `meta.maintainers` is a red flag, because I don't care about packaging the docs in this case.
