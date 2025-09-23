From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Tue, 23 Sep 2025 10:54:41 +0000
Message-ID: <444295.c3323491971@nixpkgs.nixlore.dev>
In-Reply-To: <444295@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#issuecomment-3323491971
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an issue for anyone trying to package it Pythonically.

@GaetanLepage mind taking a look? Looks either source module needs to be moved from `src` to `src/typr`, or pyproject manifest patched somehow
