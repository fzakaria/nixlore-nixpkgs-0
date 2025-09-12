From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draco: move to by-name, minimize
Date: Fri, 12 Sep 2025 16:30:45 +0000
Message-ID: <440070.c3285982593@nixpkgs.nixlore.dev>
In-Reply-To: <440070@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070#issuecomment-3285982593
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thanks for the attention! This is still a draft because the new version [`tinygltf` v2.9.6](https://github.com/syoyo/tinygltf/releases/tag/v2.9.6) is not compatible with darco, and even [v2.8.23](https://github.com/syoyo/tinygltf/releases/tag/v2.8.23) (the last 2.8 release) isn’t compatible either. I’m not sure whether I should include both versions or just embed it back.
