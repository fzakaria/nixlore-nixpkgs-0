From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rustdesk-flutter_1.4.4_=E2=86=92_1.4.5?=
Date: Sat, 17 Jan 2026 22:25:56 +0000
Message-ID: <481110.c3764411776@nixpkgs.nixlore.dev>
In-Reply-To: <481110@nixpkgs.nixlore.dev>
References: <481110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481110#issuecomment-3764411776
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pubspec.lock hasn't been updated in a long time and can only be used with Flutter 3.24. pubspec.lock.json has undergone some additional modifications. If the upstream cannot update the Flutter version it uses in this release cycle, it might be better to delete this package.
