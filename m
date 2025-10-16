From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas-reference: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 20:26:52 +0000
Message-ID: <452693.c3412723447@nixpkgs.nixlore.dev>
In-Reply-To: <452693@nixpkgs.nixlore.dev>
References: <452693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452693#issuecomment-3412723447
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `blas` gets shipped into `lapack`, we probably should consider carefully what to do
