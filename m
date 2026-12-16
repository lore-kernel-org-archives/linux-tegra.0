Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383550;
	b=jyI0nJJEeiUcNd5a+1Hup8xrbvK4/Al9OV92yYzuWhiGRmNsHOKhMhQSAF+jJ6IgHJLL
	 lJ0aV339zkivbzcTRYd/z8cyuJGAhzvKsFKpnZGYR5MFmsSL17SbLprD5PeB9C09IC6or
	 xEd0PVSsvR+gXYTWsyCJu7FlwevCV47Y5P23VFzErjADN5DWfokpiYFkb/7l8ORE22J4/
	 HVfaUlSFIkQK2e+9iEN7TdQTVOKcLJk6bpasx3jU5O+WyJARuZCSla5bx1AMi36u1d7mY
	 uWInkcBkdVBD+59ZMPzzwTMH0H5RWm45HjA+2Kv6FIgz0Wu0ARpDnFmDfcsbThXl/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
	b=hmdvFWeak3LMqRa4LEkUR3pgu1u0JcuA5FcoHe9ZeACIhHfyF11TkG+74Lc0Md3XPR35
	 tkjCP9maiOlDe8NSfC8oftNZAqx1AmgnlWihO3jbEha0hTBPkNocn5aS5t9CcWfYWpjZw
	 m/dC2ICSiNH0/w5r0qVmpLhr4/6138CYFWxvv9fkI58iQfeJ+9ycrAD8yOatNS8bV3EEo
	 m3GOva1IAEh4sLy2eK/y9GxxrGahxcEMIT/53TuzBtC1sTED6bTgbQx8aTJa04TXRntzD
	 uB8Wqdf8yNrMQh2iFvRz+/ru0IxpFqz3z5q0/16c+4PULGblnWvhlH0MpBknKwOTPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQKeq6Gk;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A543F606A32E
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A543F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQKeq6Gk
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4af81963f35so836757b6e.0
        for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 17:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383548; x=1797988348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=hQKeq6GkG4ckuxMYbE7qlUHeu5ZUJ6CdgBqS4xPZJoxgI8q0ZgjF+pMWfyVsYpHVoB
         tlXZNYi6yU0WPwT+albrTfasQzfjDl+LZBSvcxXgaE3Zr1I0loh+MF7qmIFaIG9FNh0J
         z85XdVfvqQ2tnRnw8eaRE/U+YZYvY5igcxGVltibop/ww1xKTVeNbQaJ988oWZH9+jTk
         HJ4G8pLGCvFNiOPqogjQlFmBZdONa14aZwubtZeqGut/0495nWGLLHklW4bcXrZMBYGN
         C/db7XH6p9Dmz42zpQPrwOH8PK1YJZv+7FJEnjJgnUXxWtqYBoGloPJPEWfY6mzfImF9
         ViCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383548; x=1797988348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=S1woBmdI9jewAs3j1lwkQNjnmZp0UJHUQRke67uHqzn51xVDUbgKjgqcNxkWJk3K63
         LDq+muKs/wSWE57DtsCLHjmz1pLY8Ws+bxqmMOQX9/tzVamJbugpXazC2xcRGR6AKpof
         Z76Q+7FsoUzvR/EcoN/iun0KmWs/HJPxSa+rxtmPZRDrfashg9ijFbgBdTvw4NFBkuRj
         G8SQUCbCYooltTSAuAo3AbVrfCzTR7Bm52ARMGQk4b/E8BFxpM4Xqh/YSr/Ek0ai3XAx
         cpoK/nGeTHIeRG+jrKYAvfvNDF/2EALXhMYj5oQiklobeblBr0YIanEG+GilX2pEeGd9
         dxlg==
X-Forwarded-Encrypted: i=1; AL+hErG2Wf1AJrt+tgLZVIilULu8r/5qFIef/XPyifsnWFD0PcI6G0JLfukdhVZMnPVev6C1oVET9blHpc8Yhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHd5EJ73vry61tNtzqdlyKIDBv0XtufLkcUSg7FoVRwjz+TpTKX
	Dxp9FE5f3QkUZH6APGfl/DXdGq3B/rNLESkuzl4pMjU9d6NMDTBQkvYy
X-Gm-Gg: AZFdTZe6yZJ2x6Lhto9hYmbkrmi6TI15ddwKRr2yjFn6CR2ksfXEBq3DY1P9phLv4zG
	mwIR7XKaVWNlp7YtVge7daugH05ecNhVurhMn0JX+1i3OWnGazsf8rHhPxEXJUKCBQgHsyo0ctI
	im+v8No4/OUgV/skIJ6U6xAO8WYMzqW4oA7NKH79ImxLavholibmCQaxfpEjBRME1I0WKOBrD0Q
	yfsZ4E+g3A7wSOQC5AGMONVQ35NyKakAZ3c0NZNcwzagZqPCidzjUdGoQeEQ6m6GmzBl5mqaVLz
	eLXedb7B5MFp8PytTCPA1kbOx1+sA1ZfJICn+IAfxb/vaS5RptsfCkwcf5DfNRsd/GqU917CNtD
	mGJDZjiD3f1PNDzLmiX/WaIxzrvkR8MqFnLuO+lqstEyWfwkuHFFTh+jMhLXNqY+01WOAbkOR+N
	TZxbRX+yoO8P7vhyZx9y2YpbqLO5XoXaYd+Nq+avijYXRoFB/y2I82OHS6OzSQo5k3HXNA7NHQ1
	/3iCddXHx3GZCBSp6MqGOCPxGVdTrApOuhh1/CVSa/vhUaPsz8YFecq8GyywcQE2HoUkHGDVaOL
	VjxEDf373nmTnhBYzwpqtnJqdJqaXVzbQf5D7PuBPmD5HjkYC8i2yQ6qEVsS4dTUrc2RIhzSJHE
	Qrvj6XR9DtLURQoTzpUUaVGZwMIHsU/+8Ii1V6dgTgzteTT9m9QY44nINsqeFOhqIXfx4DGzpBM
	pcwjm+blsk7V0mxdUrWBVeP/mEj+yG2x5f1uBqmTCfDwxKDYgLb95jpYKvyuNdIWcZDEo+RkIRS
	uQ=
X-Received: by 2002:a05:6808:1907:b0:57f:56ad:54c3 with SMTP id 5614622812f47-581f1e3c144mr1398616b6e.26.1797383548632;
        Tue, 15 Dec 2026 17:12:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:13 -0700
Subject: [PATCH v4 02/20] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-2-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

