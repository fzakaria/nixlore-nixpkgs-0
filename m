From: "KunyaKud" <KunyaKud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Mon, 17 Nov 2025 18:29:30 +0000
Message-ID: <462517.r3474052805@nixpkgs.nixlore.dev>
In-Reply-To: <462517@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#pullrequestreview-3474052805
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if it matters, but Hydrus has some dependency versions pinned: `numpy`, `dateparser`, `requests`, `opencv-python-headless`, `mpv`, `qtpy`, and `pyside6`. Also, should `opencv-python-headless` be used instead of `opencv4`?
