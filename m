Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720125;
	b=BrBc5Y7J7GaECBtyr/4GX3tFOxwRWt8JEC7PKk/uoheoQUgae5QpkWm2n9brxKZMlDVq
	 IIio14WmzXkk/yreNw2k4T4xHoVOwhyGfDbp5m3HbCp1sFjlPHQJ8fQ4EHe/QYX5AfwCI
	 8Wfdqiu58CHzaIw9Q3fpmQVr00fvjd7/stj3pQxCMS9oRvtDO1PG5WaYEVI6jrJwPhrh/
	 Id3907JTLBIGRkosLUsafIIHYpIsF2hSolNkzctSne3tZiOWTxbrmxfI3VxaeMV9xfxmb
	 WWWAEnLKOQCjoVxv6+OX9ORSlvY5CDEk896BCCMBYcIlAddx2/duRsXILDwEDYVigZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=QAFd8SIrMnry3TV0cvDGM1/0aXCVn+AOMXQTmxyDBuqaYHeNHPXYm30jxXQzf6phZWBC
	 Xh0Lw34giHFQDi9yOFR0bchhHqGLb+sXmr+34u5F2/cBk7xxcCOsjmFjHSo143NDPIPhN
	 IsRHgae4LJuMXGhsIRNBAPernOrnVtunG5L+PI1p4uu7aAQ/Lbs5X2q8hBeCjqOznqYbU
	 uJMFdOTAsvbMi/fSq4Z5luKSaAwqWzpMRwrI0gNdmTXtXQoF0fGHBIa68hiMy/ahKb4DR
	 hjvwUcHnc/uUdmUJScZBfmO04QiCr44geakxlKTCDV8MbmPlgdzbtrxJz8GOOshrsiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZxJhNAB;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746F3606A6AC
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746F3606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZxJhNAB
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-50a68a295c2so2141069fac.1
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720124; x=1798324924; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=ZZxJhNABZ9XfFWK6wewLbGjLpXT7W0Fu5FpDtOFkMt0tk534h+LaQegGQKMzkZuLVL
         e6CN0NfHaTWSEU0SklCXchmPe6/fypSia5Hvs+9+5RSQUC6NQcTgH5cAnA2ZInb9squd
         Q7QqmZv2UXQ3mjSXDyiQuhtv0oJS01N1XQIgcqdYh/zG7/mue/1j40Y+CJEdQi9GdHgj
         jwv5tuFkwaO46rcD8PaVMMCHVIhaRJiZwedr1ofknnIzos4AA0y3ufyEcVhjNC0/JO3l
         zg+qhpJRzTpW1yKJ5/xzrnjijy+PDBeKXjdWEQJnuRZ0Y+qc/Lu6Yefk/v8UX/vG38w6
         Awcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720124; x=1798324924;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=2XfF3Lkc+d1JanBDB15zuFeiH5yU78ta+96YGmWkRX37ponPciwSt+fuvw3rq01VZ2
         rZIOPxMR2s1cneTlbhIN65Jvl4RgAdSOtA4ptAx2xoSV1UzAwIqII7te3hdW8tyNHLTq
         w7hZkD99rgyeUySRg0iNMRvrN+Rvh9b2WlhS+7JE2tawtRbpgXxvvIGP3JzuQHVTAo1p
         w/CrvascUvwpvIZZ6U97TDIyOgk4nmENxfE7+tFTGmu5yT1lJFYMOCl0yfZ5+c8F6a8E
         m05lVYYI5V+KwZTGDLcIbWol9FtJgAft9MJfE1sOU2hvIvy46y5mIngIlOA4JlKif5cV
         DGig==
X-Forwarded-Encrypted: i=1; AL+hErH6aiWOuiOgQrOSSwbNBpTZ8aRbmgPNbSTew4kWQRn4u3W31gADwlJhesQ5zl5Q02ZRMfA1fTwscy1Vsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTlgBHVZJuKL8mDm6ha0DLknrU2V7Adeou+a1yPByVGI9OEbCB
	VOBqPjVxRfva2aDmXS4gabmEz90InJsPWIYmp8maQlkVSQtab2oCEiwj
X-Gm-Gg: AZFdTZfIdvGPooqpE8lOIfOZ1ziU2ZLxawytlqxBnaITc4/1f28KIhlfVX8BC+q59Wf
	aHTaOK6nGYl7y+8IKJHZPG5mFOMSBsFXBAPF/80eg9m+0OXv8sRqTX7cWS8iMANHKhrd/3yurvQ
	wREYkJEmlwac8lukAUKR9BBFHMut/XFP+I8KWsNs27sG4CqGvXjKs95py7cJEkshbLDWyOeBtav
	evl34FgvFlRwTeUfJq8nQenxZRTAIBpwX25hRfbvoAr6/bGFukjA+liuqBMl9yPHvp12Sf9qdbJ
	qK1AD2HHBWy1E26hmrb/wWSc4++laRh2fcRUp0hDhAC3t4BOw7G6jzgmkGs7F6GBti9WFZPwrDs
	vN+KteShLMWqWGqnzv9gFljExoEsYRNXwnLNgUt4f3Q2Ufo2m3u1Nj5vN0SE8zPOcJx+pAcdsfn
	ZTZ2llqqxI9Zlf6pbSA8kzQQCTnPGFR7K2JiCzrfJehzcrl4zcsvfizLiCSTAmhhGyWX87NG3S5
	EvQJz10X3Bh7UxayS3Idm0BICrbYaDqTaW8NFKyXRbEzA1ZctTARQBZSKEV7MkFK37KuMf3uD2+
	6I1wtVRJRloj/dUeAXOcdJFLlDueTim8XzMRtZGIKM2J49DLoSylAZO292K8gQQfI0OPTsRyJQi
	sMbReN2Yt1AO3fw+S58HXnUmwuE6QyV61wBfKAzE7WZ24Tui7RulMuHgT1rt1OvzOZY424wKFUu
	cum9b0JC/6foNpuJJ3bEEMTcj1FQPDUVfWOCng8wGQjEFSR4TIET2IkT/TmxJHawJACAbKZqJMK
	KcL
X-Received: by 2002:a05:6870:2895:b0:4a2:47f6:3cbf with SMTP id 586e51a60fabf-51219dd7867mr2339717fac.8.1797720123363;
        Sat, 19 Dec 2026 14:42:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:45 -0700
Subject: [PATCH v5 14/25] memory: tegra: Restore Tegra20 EMC timings only
 after preparation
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-14-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier clock notifier vetoes a rate change, or if the EMC has
no timing for the proposed rate, the Tegra20 EMC can rewrite its shadow
registers and force a timing update even though it staged nothing.

ABORT starts at the head of the notifier chain. Reserve the guard
before programming the shadow registers and release it on a failed
lookup. Restore the old timings only for a matching preparation.

Keep waiting for the EMC handshake on POST. The timing helpers already
log failures, so let other notifiers finish even on a lookup error
during rollback or a handshake timeout.

Fixes: 96e5da7c8424 ("memory: tegra: Introduce Tegra20 EMC driver")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter De Schrijver <pdeschrijver@nvidia.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra20-emc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/memory/tegra/tegra20-emc.c b/drivers/memory/tegra/tegra20-emc.c
index 5a6af74d5384..39e395150e43 100644
--- a/drivers/memory/tegra/tegra20-emc.c
+++ b/drivers/memory/tegra/tegra20-emc.c
@@ -188,6 +188,7 @@ struct tegra_emc {
 	struct tegra_mc *mc;
 	struct icc_provider provider;
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 	struct clk *clk;
 	void __iomem *regs;
 	unsigned int dram_bus_width;
@@ -312,26 +313,32 @@ static int tegra20_emc_clk_change_notify(struct notifier_block *nb,
 
 	switch (msg) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&emc->clk_guard, cnd))
+			return NOTIFY_BAD;
+
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
-		break;
+		if (err)
+			clk_notifier_complete(&emc->clk_guard, cnd);
+		return notifier_from_errno(err);
 
 	case ABORT_RATE_CHANGE:
-		err = emc_prepare_timing_change(emc, cnd->old_rate);
-		if (err)
-			break;
+		if (!clk_notifier_complete(&emc->clk_guard, cnd))
+			return NOTIFY_DONE;
 
-		err = emc_complete_timing_change(emc, true);
+		if (!emc_prepare_timing_change(emc, cnd->old_rate))
+			emc_complete_timing_change(emc, true);
 		break;
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, false);
+		clk_notifier_complete(&emc->clk_guard, cnd);
+		emc_complete_timing_change(emc, false);
 		break;
 
 	default:
 		return NOTIFY_DONE;
 	}
 
-	return notifier_from_errno(err);
+	return NOTIFY_OK;
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

