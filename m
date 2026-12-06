Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601021;
	b=bad3MlpA4jz8umDaTnXuIjCvCRf9XHmQtR7zAjNiAYXyg2RPAiImM/EhpdMXDbWkXsaB
	 Rtm18YQEdUKXzsrzM6G5iimgtPbk8pZ/JTBbAYvVZ85NPT+/uDMwOgg6VcJCF3LpAZj7d
	 6xktBoMk06ZGE5sGHIKfqFF5IIuGFEKRBAC8BDVxvCgs8Damyao2tGtd3yAMJqokxTBTb
	 enybXawC1JwAq3zaPBWiGPoRGyuJamqY5HRB1RXr6EwJjg5wLoAygRSDCLPsWdliPSg3x
	 J9K+BSsDyY33Bfr7RitSr7F6tRt2v2BKlHrx/+Z/6BZ+zNoxwkhjeGJp7i0tV7kvUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601021;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0K9VMfIp9q5XEo+nEdMCL8Syt8grtG8LZ55KvymeeBU=;
	b=kX+sc/t6JZEg5qKj68SogGnZO/l1lpeo2lVq0M5rJA7XP/3/5dJFQBokzdaxE1tlYido
	 BBNaDnRwXYzq33eA9uJY9bkEnKRn7x//EctoUhS+2/s9DiL6p0WYjPpK0DFn38zCyu7Rk
	 O9mm1Yee0dEz+Lo11hZBQV6rxlBrWXP8X62gPMMY4kSnRPDZYINOkILCW6mqIL9BQRq+v
	 lLHRlO1aibb20hwxbkqm/MYcNsScDDUK1XunPBigZtYvxwePlUffDOalX30Fp+UUB9vQ6
	 3ZqnpyyG/w+OTb9cOTJ/eMh9S1s6UPqIdIZ9PSXU5UXoZ1LhOztXZhyXAOLqtjpxQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHKIlvgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADF3606A33D;
	Sun,  6 Dec 2026 23:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHKIlvgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DCCF1F00A1A;
	Sun,  6 Dec 2026 23:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601020;
	bh=0K9VMfIp9q5XEo+nEdMCL8Syt8grtG8LZ55KvymeeBU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=iHKIlvgDtH1BVkoH7YxxGL7BylwW2hzzOTyRufT4aQVhY5QpBXuDrVieOPqyhaTL1
	 5j7YiWDWczYz0YvY2b0aGjVzIW/o9Vj7ULXtmeFESIwhM3Sf79MSrg9MirLw+Yderl
	 2QfpBL+ZTkzdyniI9nNqe4a0nsbJ+YYkjZz9HOl49l93ps/IZkYB8HLYxWP6CdLX5i
	 pu92zsPDHtamd75uDRFIGIPloxEYBQPDlwVlUYE9hIVRQ61cXxiN4jvJbcfwKsir8k
	 XeDiwWFKBpaqupNldwzRCYT2mxmE0oGZOSjTZo9EOVvy9qCVpxVl3busU4UfgBAhVl
	 3sddwgLRO/GTQ==
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clocksource/drivers/tegra186: depend on
 WATCHDOG_CORE=y
From: Thierry Reding <thierry.reding@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org
In-Reply-To: <179634989278.74470.12737000663467494135@163.com>
References: <179634989278.74470.12737000663467494135@163.com>
Date: Mon, 07 Dec 2026 00:50:12 +0100
Message-Id: <179660101226.311732.15327101026782919943.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1399; i=treding@nvidia.com;
 h=from:subject:message-id; bh=Lg47Q2aTwtU17rXlNpN0I9eu535kBDR1l2vjWcNPMyI=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFfS36FBX2mwVf5i4Wab4qi5LJyGt2CpKiCJQu
 MTFlTmSf5mJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxX0twAKCRDdI6zXfz6z
 oc1kD/9JiJQYCrS4wxx37xCT0lMN4XAmVYufMcqk6Z4DQX8BsHPOBNNUWfYQSHDEJqkpFJ8LOlP
 Iom1zE51VF/ewZFxHExqTN07BT6mHu7P5l/0cNKpLDQLKr6rzOzsa0rPCATZUm3JHgVR3EDcK63
 C39MpGIm2eSrWAEDRE4EOOfmE0/vJwi2NQsVgTZk1SuX8GUsflYNf65CeXgL2Y9MOApOfLqRYNR
 Fb00rVLmH1sk7S0UauD7NryE3AZX9aizGjW2ymlS5nsLZHLOtEM3hZpShke/gP5WAuUBs8WtJl+
 0F19qUADlgcXFi7BkCpHeItkU1INWZg80NHF2iskatJi7t8DqQEZznyFxJHcQDk/9d0QGlZzDAY
 XLkSa/IVEnz2nUB216x3hhxWQIjempQkemKIqNU0Q5wQUO2jqxqEJzaQewduckU7MqAESSID+Zu
 zb9hC/xTT8wRreHMv6HLnQzeQPN7ChnuCmiIqLKSIE39xxm8Eq+Vv2CUeKfnu3jc8fD7Aw12u9F
 EX9dOTPqJkQ9kO9v+tYR2e1Hj7ZCB0GGgwEDePpZ9bYZ79oDNPYJC4xaTKS+2U+bmwDLjVAL0ot
 l9ECTX4hvaWakIP/m3VOhINgaDRDsnjwMwtSwoo3PWm3zMMBXN3wHm0D7CPTuOwWKkZTsoYagXN
 LjYNQvrBr+0UjWw==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

> The Tegra186 timer's built-in code references watchdog core routines.
> Its current dependency allows a modular provider for those references.
> 
> Require WATCHDOG_CORE=y for this driver. The already-valid built-in
> configuration remains available.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 110a25357584 ("clocksource/drivers/tegra186: Put Kconfig option 'tristate' to 'bool'")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
>
> diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
> index da83483296d5..e30175dc2e08 100644
> --- a/drivers/clocksource/Kconfig
> +++ b/drivers/clocksource/Kconfig
> @@ -189,7 +189,7 @@ config TEGRA_TIMER
>  config TEGRA186_TIMER
>  	bool "NVIDIA Tegra186 timer driver"
>  	depends on ARCH_TEGRA || COMPILE_TEST
> -	depends on WATCHDOG && WATCHDOG_CORE
> +	depends on WATCHDOG && WATCHDOG_CORE=y

I thought Kconfig already had checks built-in to avoid enabling built-in
drivers against modular dependencies. So if WATCHDOG_CORE=m
TEGRA186_TIMER shouldn't even be selectable, in fact it would be
invisible because the dependency isn't met.

Does that not work currently? If I set WATCHDOG_CORE=m in menuconfig,
the entry for TEGRA186_TIMER is hidden completely, so I don't see what
issue this is trying to solve.

Thierry

-- 
Thierry Reding <treding@nvidia.com>
