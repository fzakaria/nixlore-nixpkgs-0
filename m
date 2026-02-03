From: "turian" <turian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_go_1.25.1_=E2=86=92_1.25.6?=
Date: Tue, 03 Feb 2026 10:35:45 +0000
Message-ID: <486520.c3840505844@nixpkgs.nixlore.dev>
In-Reply-To: <486520@nixpkgs.nixlore.dev>
References: <486520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486520#issuecomment-3840505844
X-GitHub-Login: turian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the relevant PR: #480465 (go_1_25: 1.25.5 -> 1.25.6)

This was **already merged** on 2026-01-16. The issue is that it hasn't propagated to nixpkgs-unstable channel yet (which still has Go 1.25.1).

Closing this as duplicate - the update exists, just waiting for channel propagation.
