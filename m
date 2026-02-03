From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix build on clang
Date: Tue, 03 Feb 2026 02:29:55 +0000
Message-ID: <486335.r3742598650@nixpkgs.nixlore.dev>
In-Reply-To: <486335@nixpkgs.nixlore.dev>
References: <486335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486335#pullrequestreview-3742598650
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you just need to change enableFeature werror from true to false
