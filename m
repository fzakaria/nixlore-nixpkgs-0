From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servarr-ffmpeg: drop
Date: Mon, 07 Dec 2026 16:51:30 +0000
Message-ID: <598761.r6225629644@nixpkgs.nixlore.dev>
In-Reply-To: <598761@nixpkgs.nixlore.dev>
References: <598761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598761#pullrequestreview-6225629644
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall LGTM.  The CI is failing because it's out of alphabetical order, but once you fix that (move it to in front of the `server*` entry, it should pass.

Reviewed-by: coolcuber <coolcuber@users.noreply.github.com>
