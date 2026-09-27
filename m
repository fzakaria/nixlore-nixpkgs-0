From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: enable libplacebo on darwin
Date: Sun, 27 Sep 2026 17:51:27 +0000
Message-ID: <559909.c5858291864@nixpkgs.nixlore.dev>
In-Reply-To: <559909@nixpkgs.nixlore.dev>
References: <559909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559909#issuecomment-5858291864
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to cherry-pick my changes from https://github.com/NixOS/nixpkgs/pull/567430#issuecomment-5856177872, the Darwin conditional can be dropped from the `withVulkan` default.
