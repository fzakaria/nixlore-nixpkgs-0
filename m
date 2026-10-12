From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: enable structuredAttrs
Date: Mon, 12 Oct 2026 12:55:38 +0000
Message-ID: <572287.c6124691460@nixpkgs.nixlore.dev>
In-Reply-To: <572287@nixpkgs.nixlore.dev>
References: <572287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572287#issuecomment-6124691460
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you also add `strictDeps = true;`?

`strictDeps` is enabled by default by `buildRustPackage`
