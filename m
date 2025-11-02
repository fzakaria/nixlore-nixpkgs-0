From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.3.2 -> 1.4.1
Date: Sun, 02 Nov 2025 16:13:33 +0000
Message-ID: <451032.c3478076829@nixpkgs.nixlore.dev>
In-Reply-To: <451032@nixpkgs.nixlore.dev>
References: <451032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451032#issuecomment-3478076829
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been trying to push an update once per minor release. Since there are so many hashes I can't get the auto update bot to work with it.

Not sure if that is because of the hashes or because of the Linux build failing. The update script did work for me running it locally. Also, it might be required to set the `passthru.updateScript`?!
