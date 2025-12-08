From: "notohh" <notohh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gale
Date: Mon, 08 Dec 2025 00:43:36 +0000
Message-ID: <468830.c3623963380@nixpkgs.nixlore.dev>
In-Reply-To: <468830@nixpkgs.nixlore.dev>
References: <468830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468830#issuecomment-3623963380
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to be fixed by bumping to `1.11.1`, although after testing #459342, i'm given a blank white screen on wayland

@TomaSajt @ToasterUwU are either of you able to test `1.11.1` on wayland vs x11? im hesitant to merge otherwise
