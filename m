From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: unpin clang_18
Date: Thu, 20 Aug 2026 12:49:25 +0000
Message-ID: <554661.c5356108052@nixpkgs.nixlore.dev>
In-Reply-To: <554661@nixpkgs.nixlore.dev>
References: <554661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554661#issuecomment-5356108052
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failure with postgresql 19 is preexisting: https://hydra.nixos.org/job/nixpkgs/unstable/postgresql19Packages.omnigres.x86_64-linux. doesn't seem like omnigres has support for it yet.
