From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: disable tests that fail on Darwin
Date: Tue, 14 Oct 2025 22:27:30 +0000
Message-ID: <452044.c3403816302@nixpkgs.nixlore.dev>
In-Reply-To: <452044@nixpkgs.nixlore.dev>
References: <452044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452044#issuecomment-3403816302
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can fix up to 597 builds on darwin https://zh.fail (actually not aarch64, so not really)
