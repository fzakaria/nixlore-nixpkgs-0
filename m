From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sun, 18 Oct 2026 09:46:32 +0000
Message-ID: <572065.rc4306559201@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232310304@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232310304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4306559201
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -197,110 +76,11 @@ Watermelon
> [...]
> -## Reference {#foo-reference}
> -
> -### `buildFooPackage` {#foo-buildFooPackage}
> -
> -Builds a Foo application from source.
> -
> -#### Inputs {#foo-buildFooPackage-inputs}
> +The Nixpkgs manual follows a set of conventions.

A single commit tries fixing both instances of this: https://github.com/NixOS/nixpkgs/pull/572065/commits/4f55158c9a97bede8b011989321d6ec32a93fd51

Another one will mention the NixOS documentation explicitly: https://github.com/NixOS/nixpkgs/pull/572065/commits/f7a655fa47ecbde9b3ecefbec86a6ef6d7f11c54

Of course, I can revert the later if this is not the direction we intend to follow!
