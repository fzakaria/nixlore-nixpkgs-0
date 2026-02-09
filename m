From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: rename from monkeysAudio
Date: Mon, 09 Feb 2026 20:40:11 +0000
Message-ID: <488473.c3873732558@nixpkgs.nixlore.dev>
In-Reply-To: <488473@nixpkgs.nixlore.dev>
References: <488473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488473#issuecomment-3873732558
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package naming guidelines say the pname and attrname should be the same.
Since pname should be lowercase i also apply that to the attrname.
So i'm currently trying to rename all ~150 packages in pkgs/by-name that don't fit these guidelines.
