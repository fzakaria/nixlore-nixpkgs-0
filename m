From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanoboyadvance:_1.8.2_=E2=86=92_1.8.3-unstable-?= =?utf-8?q?2026-05-17?=
Date: Sun, 05 Jul 2026 08:01:57 +0000
Message-ID: <537471.c4885320126@nixpkgs.nixlore.dev>
In-Reply-To: <537471@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471#issuecomment-4885320126
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I have resolved it by adding Qtwrapper with some params. but I don't understand why you want to migrate to the unstable version instead of 1.8.3 stable !

Upstream had added code handle Wayland different on Linux as well as SDL3 support (better gamepad + hot-plugging support).
