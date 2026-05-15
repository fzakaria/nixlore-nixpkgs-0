From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: move libhdf4.settings to dev output
Date: Fri, 15 May 2026 20:17:19 +0000
Message-ID: <517513.c4463224696@nixpkgs.nixlore.dev>
In-Reply-To: <517513@nixpkgs.nixlore.dev>
References: <517513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517513#issuecomment-4463224696
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, got held up with other work.

* python3.pkgs.{drf-extra-fields,netbox-documents}, python3.pkgs.django-bootstrap{4,5}, and umap all build for me, so those seem to be flaky builds
* other packages are all preexisting failures, according to hydra

So I think this is ready to merge.
