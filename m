From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_lego_4.35.2_=E2=86=92_5.2.2?=
Date: Thu, 02 Jul 2026 04:04:50 +0000
Message-ID: <529238.c4862090670@nixpkgs.nixlore.dev>
In-Reply-To: <529238@nixpkgs.nixlore.dev>
References: <529238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529238#issuecomment-4862090670
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating package is the easy part. 

Updating `security.acme.*` module on the other hand is going to be quite a feat. Here's the migration guide from upstream -- https://go-acme.github.io/lego/migration/cli/index.html
