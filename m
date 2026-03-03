From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octavePackages.audio: doesn't work when used in `octave.withPackages`
Date: Tue, 03 Mar 2026 23:22:04 +0000
Message-ID: <495990.c3994182653@nixpkgs.nixlore.dev>
In-Reply-To: <495990@nixpkgs.nixlore.dev>
References: <495990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495990#issuecomment-3994182653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WiredMic could you please push that version bump to #495985 ? When you do that, please write explicitly in the commit message that this version bump doesn't make the package functional, and mention this issue. This will help other users debug the issue with the latest version of `audio` as a start.
