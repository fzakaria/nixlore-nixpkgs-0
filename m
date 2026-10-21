From: "pmakholm" <pmakholm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 15:49:01 +0000
Message-ID: <575192.c6320165379@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6320165379
X-GitHub-Login: pmakholm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another affected module: evdi (DisplayLink).

Fix already in master https://github.com/NixOS/nixpkgs/commit/39c4b70560b1bbe71a36c43de1b1e535f3af1c84
