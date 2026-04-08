From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: renderdoc: Unable to launch certain SDL2 applications
Date: Wed, 08 Apr 2026 21:19:13 +0000
Message-ID: <507785.c4209732743@nixpkgs.nixlore.dev>
In-Reply-To: <507785@nixpkgs.nixlore.dev>
References: <507785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507785#issuecomment-4209732743
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you do me a favor and install the vulkan layers from renderdoc (should be a button on the app launch page to do so) and then launch blender with `ENABLE_VULKAN_RENDERDOC_CAPTURE=1 blender`
