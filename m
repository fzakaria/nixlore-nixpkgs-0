From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] folly: disable failing test with gcc 16
Date: Mon, 28 Sep 2026 04:07:20 +0000
Message-ID: <567521.c5863150112@nixpkgs.nixlore.dev>
In-Reply-To: <567521@nixpkgs.nixlore.dev>
References: <567521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567521#issuecomment-5863150112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, apparently it still has some issues on aarch64-linux:
https://hydra.nixos.org/build/346883626
(the other two platforms seem OK)
