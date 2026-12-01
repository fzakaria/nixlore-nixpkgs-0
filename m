From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Tue, 01 Dec 2026 09:01:01 +0000
Message-ID: <595493.c7306094309@nixpkgs.nixlore.dev>
In-Reply-To: <595493@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493#issuecomment-7306094309
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I diffed the patch added here and the one in the upstream PR and they didn't match. Didn't bother to look further.
> 
> The PR says the patch is used in debian already, maybe we can pull the patch from there instead?

@wolfgangwalther this patch is applied to 0.3.4 whereas the PR's is applied to master

the one mentioned in the PR is for Pigsty's repackaged source, so we can't use that either
