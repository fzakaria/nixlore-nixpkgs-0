From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Tue, 17 Feb 2026 11:14:36 +0000
Message-ID: <465626.c3914078091@nixpkgs.nixlore.dev>
In-Reply-To: <465626@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#issuecomment-3914078091
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I have implemented most of the changes you requested. Please resolve the review comments if they look good.
I have not added some of the ``nativeCheckInputs`` you suggested, as they aren't used by the package for its tests.

Could you also have a look at #465878 when you get the chance?
