From: "3top1a" <3top1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Sat, 25 Jul 2026 10:06:07 +0000
Message-ID: <530702.c5078090922@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5078090922
X-GitHub-Login: 3top1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blender is still crashing.

Turning on HIP in the settings causes a crash instantly:
[blender-turning-on-hip.log](https://github.com/user-attachments/files/30371197/blender-turning-on-hip.log)

Also, turning on Vulkan rendering and then restarting makes blender crash right on startup:
[vulkan-renderer.log](https://github.com/user-attachments/files/30371200/vulkan-renderer.log)
