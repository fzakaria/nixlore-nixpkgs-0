From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insecure allow requires versioned package name.
Date: Wed, 18 Mar 2026 20:41:10 +0000
Message-ID: <500776.c4085447685@nixpkgs.nixlore.dev>
In-Reply-To: <500776@nixpkgs.nixlore.dev>
References: <500776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500776#issuecomment-4085447685
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is something we'd like to change any time soon; @fxzzi's solution is a good stopgap. Please feel free to open a new issue or a PR if you have a concrete proposal for a better way of handling these that doesn't involve weakening user's security posture unnecessarily.
