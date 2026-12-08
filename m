From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: fix the passthru test with cudaSupport
Date: Tue, 08 Dec 2026 12:05:06 +0000
Message-ID: <598986.c7516332597@nixpkgs.nixlore.dev>
In-Reply-To: <598986@nixpkgs.nixlore.dev>
References: <598986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598986#issuecomment-7516332597
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! The libomp crash on darwin is fixed separately in #598913.
