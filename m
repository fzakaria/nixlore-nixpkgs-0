From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: fails to start because of vectorchord version mismatch
Date: Sun, 15 Mar 2026 15:59:58 +0000
Message-ID: <500029.c4063282538@nixpkgs.nixlore.dev>
In-Reply-To: <500029@nixpkgs.nixlore.dev>
References: <500029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500029#issuecomment-4063282538
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems you downgraded nixpkgs version. You were previously on a version of nixpkgs that provided a newer version of vectorchord. You are also on a month old build of unstable.
