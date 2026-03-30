From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: init at 1.2.1
Date: Mon, 30 Mar 2026 22:35:55 +0000
Message-ID: <505029.r4033650827@nixpkgs.nixlore.dev>
In-Reply-To: <505029@nixpkgs.nixlore.dev>
References: <505029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505029#pullrequestreview-4033650827
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this doesn't eval by default?

```
python3Packages.torch.cudaCapabilities
[
  "7.5"
  "8.0"
  "8.6"
  "8.9"
  "9.0"
  "10.0"
  "10.3"
  "12.0"
  "12.1"
]
```
