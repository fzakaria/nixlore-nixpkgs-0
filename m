From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: drop the msg about structuredAttrs being enabled
Date: Thu, 08 Oct 2026 12:53:51 +0000
Message-ID: <571700.c6060309744@nixpkgs.nixlore.dev>
In-Reply-To: <571700@nixpkgs.nixlore.dev>
References: <571700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571700#issuecomment-6060309744
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't even know if something exist yet !

Perhaps something like this would be enough ?

```
structuredAttrs is NOT enabled.

To enable it, add `__structuredAttrs = true;`.
```
