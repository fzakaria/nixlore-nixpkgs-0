From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 17 Oct 2026 11:13:58 +0000
Message-ID: <572065.rc4302464133@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232310304@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232310304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4302464133
X-GitHub-Login: hsjobeki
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

nixpkgs repository contains both the nixos and nixpkgs manual. I think this file was previously targeting both manuals and I'd like to keep it as such.

-> all documentation within the nixpkgs repository
