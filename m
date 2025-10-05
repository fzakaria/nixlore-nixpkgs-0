From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Sun, 05 Oct 2025 06:47:26 +0000
Message-ID: <447776.c3368800798@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#issuecomment-3368800798
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is missing some dependencies that are needed for text to speech, see https://github.com/NixOS/nixpkgs/pull/420698/files.
> 
> One thing to note about TTS, we did face an issue where the text to speech audio was "cutting" off during playback and haven't been able to find the culprit yet (which is not a problem with the official flatpak).

Thanks for the note.
I mistakenly did not check for any existing update PRs for Alpaca beforehand. Should I close this PR in favor of yours? :slightly_smiling_face:
