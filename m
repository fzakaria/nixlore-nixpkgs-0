From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_calibre_9.4.0_=E2=86=92_9.5.0?=
Date: Sun, 22 Mar 2026 10:14:05 +0000
Message-ID: <502162.c4105941932@nixpkgs.nixlore.dev>
In-Reply-To: <502162@nixpkgs.nixlore.dev>
References: <502162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502162#issuecomment-4105941932
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#500106 will fix this issue in master. Sadly we cannot backport the update because calibre 9+ requires python3.14, of which support is not good enough in stable to allow us to backport, that and the new features added are major.
