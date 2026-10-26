From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages: don't copy cacert trust store, but symlink them
Date: Mon, 26 Oct 2026 13:06:11 +0000
Message-ID: <579170.c6416727113@nixpkgs.nixlore.dev>
In-Reply-To: <579170@nixpkgs.nixlore.dev>
References: <579170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579170#issuecomment-6416727113
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Copies of the nixpkgs cacert bundle are left out.

Seems like we should be fine with the copy?
