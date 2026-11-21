From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 16:54:37 +0000
Message-ID: <590890.r6006738934@nixpkgs.nixlore.dev>
In-Reply-To: <590890@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#pullrequestreview-6006738934
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on my home server. It works as expected 👍.

Might be nice to add an eval warning about renaming the `DOWNLOAD_FOLDER`.

Personally I think the releases notes are too much. It's not a very critical software, and it's still in early development moving fast. So, I'd try to keep it very short, just recommend a db backup and renaming the env var without example and link to upstream changelog.

What do you think ?
