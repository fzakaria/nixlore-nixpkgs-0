From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sun, 18 Oct 2026 00:01:26 +0000
Message-ID: <575183.c6243464651@nixpkgs.nixlore.dev>
In-Reply-To: <575183@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#issuecomment-6243464651
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version is nice. I think there are two items that we need to cover:

- you probably want to mark one or all of commits with Assisted-by: tag, as per project guidelines
- we should make sure that this change doesn't break builds (I will start nixpkgs-review now)

Otherwise, I don't have objections. Unless someone else has anything to add.
