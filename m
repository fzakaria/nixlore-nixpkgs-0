From: "nihklas" <nihklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_angular-language-server_20.3.0_=E2=86=92_21?= =?utf-8?q?.1.1?=
Date: Tue, 03 Feb 2026 18:35:34 +0000
Message-ID: <484020.c3842991875@nixpkgs.nixlore.dev>
In-Reply-To: <484020@nixpkgs.nixlore.dev>
References: <484020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484020#issuecomment-3842991875
X-GitHub-Login: nihklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through their releases and found out that they still publish a built vsix file under a different tag, so the hard requirement on bazel is not there anymore and we can mostly use the same logic as before
