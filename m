From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.75.0 -> 1.76.0
Date: Sat, 05 Dec 2026 15:27:06 +0000
Message-ID: <597318.c7440437422@nixpkgs.nixlore.dev>
In-Reply-To: <597318@nixpkgs.nixlore.dev>
References: <597318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597318#issuecomment-7440437422
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/bufbuild/buf/blob/v1.76.0/CHANGELOG.md
diff: https://github.com/bufbuild/buf/compare/v1.75.0...v1.76.0

Build of `paperless-ngx` seems flaky. I am able to build it outside of `nixpkgs-review` just fine. Build failure of twenty is [preexisting](https://hydra.nixos.org/job/nixpkgs/unstable/twenty.x86_64-linux).

@NixOS/nixpkgs-merge-bot merge
