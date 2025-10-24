From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_tailscale_1.88.4_=E2=86=92_1.90.2?=
Date: Fri, 24 Oct 2025 16:26:17 +0000
Message-ID: <455009.c3443988846@nixpkgs.nixlore.dev>
In-Reply-To: <455009@nixpkgs.nixlore.dev>
References: <455009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455009#issuecomment-3443988846
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package it this morning and ran into a persistent test failure in `health_test.go`. It's fixed on the main branch, but I didn't see the right commit to pull in immediately.

I think I'll follow my initial approach and slow-roll this.
