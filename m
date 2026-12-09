Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787587;
	b=UtrguPxjiGCA2xhijztEGhdSDQThzuYvg+AYMOXj8KxzHAf8P/JRhZqoouiwRIxjv+15
	 aa6UBwveRaI6vWM0UVInyNwuMSkwcICT3+WJR8T6hBZ6XiOb75WuDjAMS+wwMIUhUHP/z
	 ue+1yzIYThmJHPausKMJeemdKtYnXZrDiHH2MAMQ++LzguG0SE2u8FutoYKbnBWSQf/Uy
	 4X0RMNLVEeYgWVMOtbzZN5wS17PIGtNrDESbiOi0lvmPE4XPwFunc8fhkGfEcHrgeHR35
	 TGf2sXzkaEQNCdET1Cn47OyHL7UzwyjfnA02mddG6wBNSkEWplSrReogeK14l16RwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787587;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9ck9P6zrSr9FIdyndnFaBA+MfuTjXcAD4Z4l7cSG1cw=;
	b=4CSPQumVD19f4GX+vWu5X5yCpMKVV6xGEYdwjquo/CWxm6NoFZNvoaxBIOFUHczLRssF
	 QToe37U663dQB+Vu+tUDfKxXbsDKFKd+eSeY8FXEfnWEDw5noT6nyfzsOeeDo7h2C9rpI
	 XYyQmgiw4RjPTX6IPLC+MHUDJH32jENhbUNwisCcOL9XHAO6m4Q09vGpehZhetTjFURVY
	 kNZigWtJDGRLzDjWkZHbA7gK2FTVQhutfS4mczoyyT5Nha4JeDDZVrrqIyxoTxaqwuh7W
	 5fZW5ix1Apj7yDDq8XgqfTyEi2wxbqRH0alVlW43uBDrI/qa3MIzr7zllYs3/Ur5Mpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CJSnhW9f;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA0C606A31D;
	Wed,  9 Dec 2026 03:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CJSnhW9f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9c
	k9P6zrSr9FIdyndnFaBA+MfuTjXcAD4Z4l7cSG1cw=; b=CJSnhW9fM+5fnBhX/P
	nR9QqwiWC6DgT7pm23xr8UeO0XbvPHVD5FxUwEYYWETSRTp40Akkuhd4NEIZD5HA
	Vuthi/PtiI8QZ/VWDVGe4fX/B8u3FwrrhXwYrWWoc1bno6NVcKcy+mrOWB0a2t6e
	PjjZ4MFcwfatGMIyoHACs6q3I=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3Fy5tzRhrtnkvOQ--.52676S2;
	Wed, 09 Dec 2026 11:39:26 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc/tegra: pmc: Fix powergate clk_rates cleanup leaks
Date: Wed,  9 Dec 2026 11:39:25 +0800
Message-ID: <20261209033925.399-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3Fy5tzRhrtnkvOQ--.52676S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4rZFyDur4kZw48Jr4xZwb_yoW5GrW7pa
	ykGryYkw1UJr1rt3WDJay8u3s7uFWxZFy7G3y5u3srZFs0gryvgryavrWUGFZ3Aas7ta1U
	tw1jyryUAF129F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWT5LUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9A5vXWsYzW6WLgAA3g

From: Yi Lu <amatri@whu.edu.cn>

Commit 66ee50c6e234 ("soc/tegra: pmc: Ensure that clock rates aren't too
high") added dynamically allocated pg->clk_rates arrays to powergates,
introducing three heap memory leaks on error and teardown paths:

1. In tegra_pmc_powergate_sequence_power_up(), if allocating
   pg->clk_rates fails, the error path calls kfree(pg->clks) instead of
   kfree(pg). Because pg was just zero-allocated and pg->clks is not
   assigned until later (to a stack pointer), kfree(pg->clks) is a no-op
   and leaks pg.

2. In tegra_powergate_add(), the remove_clks label frees pg->clks after
   tegra_powergate_of_get_clks() has succeeded, but omits
   kfree(pg->clk_rates). This leaks pg->clk_rates on any subsequent
   initialization failure as well as unconditionally when
   CONFIG_PM_GENERIC_DOMAINS is disabled.

3. In tegra_powergate_remove(), pg->clks and pg are freed without
   freeing pg->clk_rates, leaking pg->clk_rates when powergate domains
   are removed on probe unwind.

Free pg on pg->clk_rates allocation failure in
tegra_pmc_powergate_sequence_power_up(), and free pg->clk_rates before
pg->clks in both tegra_powergate_add() and tegra_powergate_remove().

Found by static analysis and cross-compile tested for arm64 with
CONFIG_ARCH_TEGRA=y and CONFIG_SOC_TEGRA_PMC=y.

Fixes: 66ee50c6e234 ("soc/tegra: pmc: Ensure that clock rates aren't too high")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/soc/tegra/pmc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e959..3cdd08b 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -1134,7 +1134,7 @@ int tegra_pmc_powergate_sequence_power_up(struct tegra_pmc *pmc,
 
 	pg->clk_rates = kzalloc_obj(*pg->clk_rates);
 	if (!pg->clk_rates) {
-		kfree(pg->clks);
+		kfree(pg);
 		return -ENOMEM;
 	}
 
@@ -1417,6 +1417,7 @@ remove_clks:
 	while (pg->num_clks--)
 		clk_put(pg->clks[pg->num_clks]);
 
+	kfree(pg->clk_rates);
 	kfree(pg->clks);
 
 set_available:
@@ -1555,6 +1556,7 @@ static void tegra_powergate_remove(struct generic_pm_domain *genpd)
 	while (pg->num_clks--)
 		clk_put(pg->clks[pg->num_clks]);
 
+	kfree(pg->clk_rates);
 	kfree(pg->clks);
 
 	set_bit(pg->id, pg->pmc->powergates_available);
-- 
2.43.0

