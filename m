From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Fri, 24 Apr 2026 00:43:36 +0000
Message-ID: <499014.c4309607158@nixpkgs.nixlore.dev>
In-Reply-To: <499014@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#issuecomment-4309607158
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still requires HIP_DEVICE_LIB_PATH and hipcc in PATH, if I understand that correctly? Dropping CPLUS_INCLUDE_PATH from vllm wrapper
