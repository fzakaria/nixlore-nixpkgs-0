From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix unsubstituted placeholders in `.desktop`
Date: Thu, 22 Jan 2026 22:40:56 +0000
Message-ID: <481440.c3787101276@nixpkgs.nixlore.dev>
In-Reply-To: <481440@nixpkgs.nixlore.dev>
References: <481440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481440#issuecomment-3787101276
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we need a VM test that checks if we can launch the .desktop file? Kinda unfortunate we broke this on stable
