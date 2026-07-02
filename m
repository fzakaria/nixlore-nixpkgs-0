From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 02 Jul 2026 19:35:36 +0000
Message-ID: <527753.c4869802667@nixpkgs.nixlore.dev>
In-Reply-To: <527753@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#issuecomment-4869802667
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several changes:
1. You can now disable the automation just to get access to the installation helper
2. Tests
3. attrset for icons that live in "/share/icons" 

also greatly improved the errors as many weren't very good before.
