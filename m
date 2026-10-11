From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 11 Oct 2026 22:33:35 +0000
Message-ID: <567960.c6114642727@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-6114642727
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re. glibc: we're on the latest release for a few weeks and patch updates for security fixes are not breaking, so I'd apply them as needed.

re. kernel: 5.10/5.15 were already removed: https://github.com/NixOS/nixpkgs/pull/570647
