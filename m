Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214651;
	b=LKywHoDtXAkjAWQ6S71CjqPfQYAaJDxcvryu2IJH22YCl/g+13wIIiX06xC4XM+GDVZh
	 gUi0bZgNdTkl/SY/W78XtF03iHsVrnSd4ooyI5R39Er/Cq2w2DKCnvyYsdb0sTRg+5iqp
	 Wa+BFMBkWTVsHXlKN6xO6y3IXFPT/MmurH/z61of+3uiwctRJZMfvOLIumwLyY/hONeyx
	 IU94hnp/oEl+BAL2xbShNMbAJanN8UXDq9PVY3ALRibkua8u+ji+jhJwsRQgx+/1nOxEk
	 /Xakgx/8lks1erCJmSmaciuq9CVzwf+aXJ05YpgN8Y5APwPefLjEYipyLNSiG1PvBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
	b=fx66WC7mPBd0XrUnI8HrIngLjblTfC5S/QPps3aVPAqNqug0S2gDnR3wXdHq/7G1U7xv
	 Ao6qOAd70lWvh6wxyeRLSWbGxxe+rJ2nHoyKsbZlmTaZKFICfxdzO2FV7Fqy0ZGsgtGLE
	 DorYieKhJIutqBexiG49V5ekQaj4laq7til4aRyoVZxHnHAGi+2nYxaRsAqEFxq57rSqm
	 A7Syiq2djnVzJ60ng7HYMdtoAUu63GnxtxIjuNW9qEIGqvKBpnEJWO4ehJ3jNhuqSJqDG
	 1vvh8umvPp1nTgZ0pi5ivhEQTicKEiS49Lj+xVEL2Zzs2xsokjmF8VRSLNoofhXRtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KurRRaVX;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF8D60A2602
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 02:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF8D60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KurRRaVX
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-475920b9ca2so931885fac.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 18:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214650; x=1797819450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=KurRRaVXoKPvsuANX8IYisNKm64ZoLg4bBgNlv5uLz8CDjxICYwlRK4WvHykyOAFpE
         USueapwTi25su90VN4v14p7xouGC5wE5+r12+HHe38NySjydzr+9qhkPa5QgEezkTZaw
         x0N52nt5Up2qWxIYr/kNA0vRhfPquZo3tvGKOUiQWy6edlmSihLDspqEYbv3QbLp5ZyE
         XIRf6moN9OQBommwoVDjnzcSU/Y0PUzzqWrdXeYiQ/dfh6D5UPYy6M9IzdGem5yUDePz
         K90QNIvG8/R3AOlt/6k/PdWxra7kIAc96BwQ9Pp6XSm8MCt/VkAZ+Wfx5Mik2O/ZTcc5
         DnBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214650; x=1797819450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=gzoHE0wWuVtDZkecnYrA8WlUCwzKYadyUTpWfRJi2NgdmDvXRPpJvoSEdrVEUhvR1j
         tApVsR6SkOxSj2UQZyZFbh2jA6lnVDN9VEfDGTIgKxIROCLD7VkQo/HdI5Oz/I64bYWe
         f5lodAxyfKtglEFGtJbZOb0njsbpM9QOWey0Yju7Zr2YSzWfNZpSvCip1n0vxndjIJrG
         qnYEemiPq2V91BjZHQAOcmql4DrzRdcjXKhfW3OITJsmV/XVLFGw1NmYWeYWrq+dJH0p
         TOeK6SswQCURNDO1bwt408YYynrk6ZKlK2DmYu4rfprQ6N1IUFwF9Q/n1BdpZ34y0o4f
         Ergg==
X-Forwarded-Encrypted: i=1; AL+hErFy/PGNKyLIWYqxtCBlxaSnXY2WCy5hvVRoNjgc5EpwfurFx5WjZLoGgcPbiHOBANTliQEbtWG+rlHyrg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/amoLzzY2F91eDzzphgoLXRVvX2sFUBBRtlm04M4I9k3aUcVCG
	AOR6CMNgrNH3J6vtj5VYv04VuG3DLOLz/zADP7kH13KtvGNelfFfNUxg
X-Gm-Gg: AZFdTZdYAYbnEZKPdguG6GrdmC7Xio7c73s80Klo/mQ7tLk/Z1f0CZnq6/j6zzcQ9ao
	R8o0D74lQp2WzqDycT22uHBNhI8If2BCD52YzNVP2K/w6bCXOflsUx/HRSMx0A2UkyGpx2EKJJH
	/B6KsDnz18Ll1Ubv3rSsTlMB/eSr6u6BOXYZlYw9hy93U9XaPo4QXFsR61Re+5pajbWqTJsW9o7
	VEy5xCiToT6NBQhbIOsnA2FbH+EVuGqPGApEeqpSn6USwvEKSQo1o6GZ3CvrwlShE0ULx77Cnmf
	hFqMJ7pY1UAWROgv4QLt9o2O4sgIwWrxn+OtmpoPYH5kgn1d1uCTpqM4SkujUj71H8k+KMSxekl
	AadaPggL6tUToKdQ4N8MBogFXUk8ah2JkohC3xJ38tRtYZLU7jdF/A7RAYKjIMWAegy+5EAvC8R
	knVRKIENy4vqVAZZrzcc1nAejawDpdLhYrfMpL8jXK2aalvVUPlgaJ6J5ZVZjurSM5RqzDkOmIl
	jaeFsaPu+jxsryHrTM6b7NVp6BiP2w0QpUAa4zBPQMl9SWDcW7r51xF65YAl6W8Puk5qMO96eQo
	C8LoMua6lcWsQcAuoFYVIojpnJICdDs93TioNAAYAtpF34hr7wBUcHO2NL8o6WdKn+SpIUVx0F+
	7JZjCsWzrmjwDfSzRirkop82Saw/WEZjxsBpNv2ZISOPt3vJQJO0YReC2JyvXB9X3OLAxdHDIxr
	JFVHCGfBsk3cn8duab5TfdxVqgUMRhVgBuFzDEnZJV470MEaQBa1T673my0x+l+YkssjaAvv41h
	58=
X-Received: by 2002:a05:6870:3182:b0:4a8:3c42:2dca with SMTP id 586e51a60fabf-4fe247bd130mr5109603fac.8.1797214650028;
        Sun, 13 Dec 2026 18:17:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:01 -0700
Subject: [PATCH v3 02/19] memory: tegra: Leave the Tegra30 EMC state
 unchanged on clock abort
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-2-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If the EMC notifier rejects a clock rate with no matching timing, the
clock framework sends ABORT even though preparation returned before
touching the controller. The abort handler then marks a healthy EMC
unusable: every later timing change is rejected. The same can happen
if a peer vetoes before the EMC notifier is called.

Set bad_state only after both the EMC and MC timing checks succeed.
A missing MC timing makes emc_prepare_mc_clk_cfg() fail before it
changes any state. Leave the flag alone on ABORT so an untouched EMC
can retry, while a partially prepared one stays protected until a
successful completion.

Fixes: 51bb73f93410 ("memory: tegra30-emc: Firm up suspend/resume sequence")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra30-emc.c | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/drivers/memory/tegra/tegra30-emc.c b/drivers/memory/tegra/tegra30-emc.c
index cfedaf96d1d8..c8afe8bbe27f 100644
--- a/drivers/memory/tegra/tegra30-emc.c
+++ b/drivers/memory/tegra/tegra30-emc.c
@@ -524,14 +524,14 @@ static int emc_prepare_timing_change(struct tegra_emc *emc, unsigned long rate)
 	dev_dbg(emc->dev, "%s: using timing rate %lu for requested rate %lu\n",
 		__func__, timing->rate, rate);
 
-	emc->bad_state = true;
-
 	err = emc_prepare_mc_clk_cfg(emc, rate);
 	if (err) {
 		dev_err(emc->dev, "mc clock preparation failed: %d\n", err);
 		return err;
 	}
 
+	/* After timing validation, only a completed change makes it safe to retry. */
+	emc->bad_state = true;
 	emc->vref_cal_toggle = false;
 	emc->mc_override = mc_readl(emc->mc, MC_EMEM_ARB_OVERRIDE);
 	emc->emc_cfg = readl_relaxed(emc->regs + EMC_CFG);
@@ -823,18 +823,6 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 	return err;
 }
 
-static int emc_unprepare_timing_change(struct tegra_emc *emc,
-				       unsigned long rate)
-{
-	if (!emc->bad_state) {
-		/* shouldn't ever happen in practice */
-		dev_err(emc->dev, "timing configuration can't be reverted\n");
-		emc->bad_state = true;
-	}
-
-	return 0;
-}
-
 static int emc_clk_change_notify(struct notifier_block *nb,
 				 unsigned long msg, void *data)
 {
@@ -853,10 +841,6 @@ static int emc_clk_change_notify(struct notifier_block *nb,
 		enable_irq(emc->irq);
 		break;
 
-	case ABORT_RATE_CHANGE:
-		err = emc_unprepare_timing_change(emc, cnd->old_rate);
-		break;
-
 	case POST_RATE_CHANGE:
 		err = emc_complete_timing_change(emc, cnd->new_rate);
 		break;

-- 
2.53.0

