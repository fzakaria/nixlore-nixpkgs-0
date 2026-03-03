From: "jeanlucthumm" <jeanlucthumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pysilero-vad on aarch64-darwin
Date: Tue, 03 Mar 2026 04:20:00 +0000
Message-ID: <491459.c3988559005@nixpkgs.nixlore.dev>
In-Reply-To: <491459@nixpkgs.nixlore.dev>
References: <491459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491459#issuecomment-3988559005
X-GitHub-Login: jeanlucthumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt This was fixed upstream in rhasspy/pysilero-vad#15 (merged Feb 12), but no release has been cut since v3.3.0 (Feb 9). Is the right move to patch this in nixpkgs or wait for the next release?
