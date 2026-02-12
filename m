From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: use patch from upstream
Date: Thu, 12 Feb 2026 08:27:24 +0000
Message-ID: <487580.c3889422515@nixpkgs.nixlore.dev>
In-Reply-To: <487580@nixpkgs.nixlore.dev>
References: <487580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487580#issuecomment-3889422515
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we replace the vendored patch with `fetchpatch2`? I'm not sure if we want to update to latest commit just fix building.

This makes sense. I have updated this PR to use the patch from the upstream repository.
