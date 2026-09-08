From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adw-bluetooth: migrate to typescript 7
Date: Tue, 08 Sep 2026 20:34:09 +0000
Message-ID: <560519.c5591495663@nixpkgs.nixlore.dev>
In-Reply-To: <560519@nixpkgs.nixlore.dev>
References: <560519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560519#issuecomment-5591495663
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not run `adw-bluetooth` as indicated in the PR. That said, I used diffoscope to compare the outputs of builds with and without this PR, and the difference is trivial, so in theory this PR should not cause any regression.
