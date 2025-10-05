From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 06:37:02 +0000
Message-ID: <448617.c3368796224@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368796224
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, cosmic-greeter needs cosmic-comp. Once I add it to systemPackages, I see a gray screen not a blinking underscore anymore. 

![Image](https://github.com/user-attachments/assets/4fb7e0ec-e74d-4f74-b912-b14f3d282148)
