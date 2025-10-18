From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktls-utils: fix meta.mainProgram
Date: Sat, 18 Oct 2025 19:25:45 +0000
Message-ID: <453204.c3418756939@nixpkgs.nixlore.dev>
In-Reply-To: <453204@nixpkgs.nixlore.dev>
References: <453204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453204#issuecomment-3418756939
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
results/ktls-utils-x86_64-linux/
├── bin
│   └── tlshd
├── etc
│   └── tlshd.conf
├── lib
│   └── systemd
│       └── system
│           └── tlshd.service
└── sbin -> bin
```
