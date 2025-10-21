From: "speediedan" <speediedan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.finetuning-scheduler: update hash
Date: Tue, 21 Oct 2025 05:55:45 +0000
Message-ID: <454010.c3424816127@nixpkgs.nixlore.dev>
In-Reply-To: <454010@nixpkgs.nixlore.dev>
References: <454010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454010#issuecomment-3424816127
X-GitHub-Login: speediedan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please ask upstream not to overwrite their tags.
> 
> Done: [speediedan/finetuning-scheduler#2](https://github.com/speediedan/finetuning-scheduler/pull/2)

Apologies for the oversight! Hit a `pypa/gh-action-pypi-publish` action incompatibility during the publish to testpypi and after the failed job should have published a post-release for the metadata fix instead (i.e. v2.9.0.post0). Won't make that mistake again, thanks for letting me know!
