From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] folly: disable failing test with gcc 16
Date: Mon, 28 Sep 2026 05:59:04 +0000
Message-ID: <567521.c5864340824@nixpkgs.nixlore.dev>
In-Reply-To: <567521@nixpkgs.nixlore.dev>
References: <567521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567521#issuecomment-5864340824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed at least two attempts on Hydra, but now it did succeed (I forced it to the other Hydra's builder).
