From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-core: init at 1.0.1
Date: Sun, 05 Jul 2026 20:13:42 +0000
Message-ID: <538483.c4887449946@nixpkgs.nixlore.dev>
In-Reply-To: <538483@nixpkgs.nixlore.dev>
References: <538483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538483#issuecomment-4887449946
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine, but for what it's worth I did see a test failure (probably flaky, odd the PyTest annotation for flaky wasn't picked up?) on my 4090: https://gist.github.com/ConnorBaker/ca66099d07bf92fc7fcc9ca709108de7.
