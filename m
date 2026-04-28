From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kvazaar
Date: Tue, 28 Apr 2026 08:15:22 +0000
Message-ID: <514347.c4333473099@nixpkgs.nixlore.dev>
In-Reply-To: <514347@nixpkgs.nixlore.dev>
References: <514347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514347#issuecomment-4333473099
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a signature error and as this is using ffmpeg in its tests I assume it to be related to #511265.
