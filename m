From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wayfire_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 02 Sep 2025 08:10:43 +0000
Message-ID: <439031.c3244262184@nixpkgs.nixlore.dev>
In-Reply-To: <439031@nixpkgs.nixlore.dev>
References: <439031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439031#issuecomment-3244262184
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one issue i ran into when trying to tackle this is that firedecor won't build with wlroots 0.19. it's been abandoned by upstream. but removing it has side effects in MATE since there's references to it.
