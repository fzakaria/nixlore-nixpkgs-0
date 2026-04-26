From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for fetcher `fetchMavenArtifact`
Date: Sun, 26 Apr 2026 20:30:21 +0000
Message-ID: <504117.rc3144114138@nixpkgs.nixlore.dev>
In-Reply-To: <504117.patch.d676343f4562@nixpkgs.nixlore.dev>
References: <504117@nixpkgs.nixlore.dev> <504117.patch.d676343f4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504117#discussion_r3144114138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1027,3 +1027,39 @@ fetchItchIo {
>    upload = "13371354";
>  }
>  ```
> +
> +## `fetchMavenArtifact` {#fetchmavenartifact}
> +
> +`fetchMavenArtifact` is a fetcher for downloading Artifacts from the [Maven project](https://maven.apache.org/). It accepts the following arguments:

```suggestion
`fetchMavenArtifact` is a fetcher for downloading artifacts from the [Maven project](https://maven.apache.org/). It accepts the following arguments:
```
