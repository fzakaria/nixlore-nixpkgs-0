From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.410 -> 0.0.420
Date: Sat, 28 Feb 2026 01:50:33 +0000
Message-ID: <494918.c3976045114@nixpkgs.nixlore.dev>
In-Reply-To: <494918@nixpkgs.nixlore.dev>
References: <494918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494918#issuecomment-3976045114
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog mentions auto update will now try to update the binary executable. Need to wrap `--no-auto-update` to disable it. Updated in https://github.com/NixOS/nixpkgs/pull/495050
