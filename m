From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vicinae: Added vicinae
Date: Wed, 08 Oct 2025 15:09:27 +0000
Message-ID: <449957.c3382025956@nixpkgs.nixlore.dev>
In-Reply-To: <449957@nixpkgs.nixlore.dev>
References: <449957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449957#issuecomment-3382025956
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and a non-blocking tip for the future (and your own convenience): never use your fork's `master` to make PRs from, always branch out
- your fork's `master` is only for being synced with the upstream `master`
- with a separate branch, you can rebase it onto a fresher `master` commit, if necessary

This PR can still be accepted as is, DO NOT CLOSE IT
