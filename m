From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] v4l related changes
Date: Fri, 21 Aug 2026 22:27:05 +0000
Message-ID: <452012.c5376045918@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012#issuecomment-5376045918
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah just rebuilt `v4l-utils.lib` and it's building all the binaries, including the qt depending ones - this is what I'm trying to avoid with this PR and with libv4l this doesn't happen
