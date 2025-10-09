From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catimg: fix build with cmake 4
Date: Thu, 09 Oct 2025 09:12:12 +0000
Message-ID: <449906.c3384920132@nixpkgs.nixlore.dev>
In-Reply-To: <449906@nixpkgs.nixlore.dev>
References: <449906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449906#issuecomment-3384920132
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thinking, I was pondering how this could be handled long term because carrying it as a non-patch is problematic. I've opened a PR upstream (https://github.com/posva/catimg/pull/73) and I'll open a fresh pull request to carry that properly.
