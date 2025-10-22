From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Wed, 22 Oct 2025 09:50:40 +0000
Message-ID: <453264.c3431434288@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#issuecomment-3431434288
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR / Eval / compare (pull_request_target)
```
hyprlauncher = throw "hyprlauncher has been removed as the repository is deleted"; # Added 2024-12-27

-> error: hyprlauncher has been removed as the repository is deleted
```

How can I fix this test error?
I've removed the alias, but the comparison throws an error.
