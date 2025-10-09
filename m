From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Thu, 09 Oct 2025 14:57:09 +0000
Message-ID: <449760.c3386213135@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3386213135
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this currently requires https://github.com/NixOS/nixpkgs/pull/449689 to build since it uses `gtk3`. In my setup I just added that patch as an overlay to nixpkgs
