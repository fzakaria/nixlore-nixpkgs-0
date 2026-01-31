From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave: Some text is not rendering
Date: Sat, 31 Jan 2026 22:27:14 +0000
Message-ID: <459131.c3829479053@nixpkgs.nixlore.dev>
In-Reply-To: <459131@nixpkgs.nixlore.dev>
References: <459131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459131#issuecomment-3829479053
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `/nix/store/dqc7wm0a797frqqsndka9q3dif77nhsj-chromium-144.0.7559.109/bin/chromium-browser --user-data-dir=/tmp/chrome-debug --no-first-run` shows the characters on Ubuntu but not my NixOS 25.11, suggesting it is indeed some system font problem.
