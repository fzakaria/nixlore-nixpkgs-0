From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 4.0.23 -> 5.0.0
Date: Mon, 13 Apr 2026 15:41:27 +0000
Message-ID: <489359.c4237696170@nixpkgs.nixlore.dev>
In-Reply-To: <489359@nixpkgs.nixlore.dev>
References: <489359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489359#issuecomment-4237696170
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emscripten packages still broken on darwin because of the dylibs, and faust just is having another sdk issue -- looks good. If ofborg doesn't get through the mac build today I'll merge.
