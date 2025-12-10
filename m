From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Wed, 10 Dec 2025 10:20:50 +0000
Message-ID: <435794.c3636365285@nixpkgs.nixlore.dev>
In-Reply-To: <435794@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#issuecomment-3636365285
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure that we want to proceed with ROS packaging in this way? Wouldn't it be better to have something like ``rosJazzyPackages.ament-cmake-core``, similar to how Python packages are structured?
