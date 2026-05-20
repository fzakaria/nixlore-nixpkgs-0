From: "demic-dev" <demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for fetcher `fetchMavenArtifact`
Date: Wed, 20 May 2026 16:50:32 +0000
Message-ID: <504117.rc3275658536@nixpkgs.nixlore.dev>
In-Reply-To: <504117.rc3144116735@nixpkgs.nixlore.dev>
References: <504117@nixpkgs.nixlore.dev> <504117.rc3144116735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504117#discussion_r3275658536
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1027,3 +1027,39 @@ fetchItchIo {
> [...]
>  }
>  ```
> +
> +## `fetchMavenArtifact` {#fetchmavenartifact}
> +
> +`fetchMavenArtifact` is a fetcher for downloading Artifacts from the [Maven project](https://maven.apache.org/). It accepts the following arguments:
> +
> +- `groupId`;

fixed :)
