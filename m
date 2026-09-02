From: "5p4rky123" <5p4rky123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS hdajackretask system override failure
Date: Wed, 02 Sep 2026 06:22:43 +0000
Message-ID: <559016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559016
X-GitHub-Login: 5p4rky123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone,
I have been using hdajackretask for switching one of the audio jacks from a microphone to a headphone jack as my other audio jack broke.
All other distro's ive used this on has been able to install the override with no problems but for some reason when I try to install the override on my NixOS installation it gives me this error.

`mv: cannot move '/tmp/hda-jack-retask-LMZ6U3/hda-jack-retask.fw' to '/lib/firmware/hda-jack-retask.fw': No such file or directory`

I was wondering what the recommended way of achieving this would be?

Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559016
