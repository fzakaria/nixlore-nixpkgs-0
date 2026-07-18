From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mycustomapplication
Date: Sat, 18 Jul 2026 19:16:11 +0000
Message-ID: <542550.c5012574296@nixpkgs.nixlore.dev>
In-Reply-To: <542550@nixpkgs.nixlore.dev>
References: <542550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542550#issuecomment-5012574296
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thesleepyraven thanks for your feedback. I closed #542585 because  no package in nixpkgs uses these versions yet. The tested workaround above should help you with your application in the meantime. As soon as a nixpkgs package needs these versions the PR can be reopened or the fix reused.
