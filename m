From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Sat, 24 Jan 2026 09:54:48 +0000
Message-ID: <477665.c3794352295@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#issuecomment-3794352295
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, while I agree with the PR in principle, we can't have evaluation warnings on this stage apparently.
What's the recommended way to do it since package problems/warnings are still not a thing?
