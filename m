From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmserve: init at 0.0.8
Date: Thu, 30 Apr 2026 11:24:21 +0000
Message-ID: <515018.c4352034299@nixpkgs.nixlore.dev>
In-Reply-To: <515018@nixpkgs.nixlore.dev>
References: <515018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515018#issuecomment-4352034299
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look, @dwt. Adding `__darwinAllowLocalNetworking = true;` did indeed help, much appreciated 🙏
