From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Sun, 12 Apr 2026 12:36:14 +0000
Message-ID: <509225.c4231516330@nixpkgs.nixlore.dev>
In-Reply-To: <509225@nixpkgs.nixlore.dev>
References: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225#issuecomment-4231516330
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, this is really helpful. 

I was confused because my current vivaldi shows vulkan already as enabled with details about the used GPU, but your requestAdapter() call failed. So this should be testable now for me - I need some minutes for that, and will report back soon.
