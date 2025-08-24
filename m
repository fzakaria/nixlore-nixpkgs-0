From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanri: run nixfmt
Date: Sun, 24 Aug 2025 07:23:51 +0000
Message-ID: <436383.c3217904527@nixpkgs.nixlore.dev>
In-Reply-To: <436383@nixpkgs.nixlore.dev>
References: <436383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436383#issuecomment-3217904527
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this CI was passing for the formatting

Yes, it passed last month with the old nixfmt but fails with the new nixfmt. Has happened a few times recently, see https://github.com/NixOS/nixpkgs/pull/431146. These issues shouldn't happen once the merge queue is enabled.
