From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_python3Packages.molecule-plugins_23.5.3_?= =?utf-8?q?=E2=86=92_25.8.12?=
Date: Wed, 10 Dec 2025 02:19:55 +0000
Message-ID: <469255.c3635070616@nixpkgs.nixlore.dev>
In-Reply-To: <469255@nixpkgs.nixlore.dev>
References: <469255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469255#issuecomment-3635070616
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rad4day You can open a PR anyway and people will point out what else needs to be changed. For example, I suggest moving to `fetchFromGitHub` and using `pyproject = true`.
