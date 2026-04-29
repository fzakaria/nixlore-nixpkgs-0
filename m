From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 18:42:02 +0000
Message-ID: <514587.rc3163362758@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3163362758
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
> @@ -121,6 +121,8 @@ body:
>            required: true
>          - label: "I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it."
>            required: true
> +        - label: "I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it."

```suggestion
        - label: "I assert that I have read the [AI/Automation policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it."
```
I think AI contributions will become more and more popular than every other automation combined so lets reorder words here and in every other place
