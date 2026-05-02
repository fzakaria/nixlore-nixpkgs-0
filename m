From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sat, 02 May 2026 18:55:06 +0000
Message-ID: <506438.c4364502812@nixpkgs.nixlore.dev>
In-Reply-To: <506438@nixpkgs.nixlore.dev>
References: <506438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506438#issuecomment-4364502812
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes implemented in by-name migration commit

Could you move them to the update commit? Otherwise, after the first commit the package is not fully functional, e.g., the `mainProgram` is not correct.
