Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147980;
	b=G2+D62G05MK7a4FgWIxPDf4KD7uN4gsfE3LutnX8lFdDGAHrNqenbg5LzREgCaW8FO2x
	 /w8yGx8cXznAq+VXW1qaeY+L3yIYVxMNWFcG3Ze0hwcAyxOG2exkvJsUOY7lymQmEkqOv
	 sG+R5bm0qL4cll1WgTkBi+OKCe3IpU9HMjrCPeLdu0dKLZ/kz3cN8PXFWO6cUmJqU3gX7
	 wgLQOvPf2Q0aMKs8suVh1u6YvaIZ1Z6hWplf8FbJAb5U80LnHSSjmgSvGR5xeKjIzM0VG
	 hn/OUOpw3t2M8DNdpOIVgJLQyVyWeWT3BIw0kUDTlNKEr/gOTt4GUahlxfL4VkzTNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=wrOWFk3uEBZy4g9cHIaVaSWN7N0Ga9RqPIj6iw8cZeI=;
	b=OGkJjasU1C33qzpUlgIJmVvlEM790E6uVEZfltemh62oamh+w8j35m+x4etgpwdLb1+A
	 fQtmr+7XVQIlZr1EEgMDM3SgNt5SUjwXh68OSP6RRgzD0skCJtN2MerSnVlIwTMyNV9aR
	 S0V7oo/ArTmbkc4GWd8o20TuU5+wCYbSAoVHlfjuAC2CBevZ3sDIPtQS5+ku6mDcxo7m5
	 IJiyWhjPsSgcO2dvEcFUOzumg5KVRHiTDnFjUjD670C7CEgjvyE5lgKm/ZkBatvFoXoxT
	 usSxj48PWDWq0j5C0kB79pp2vw4wMamj51ecPRVp0mAszWCqz2PbHbosp1OY5lLBT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OMOHVmgA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310B2606A33F
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 17:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310B2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OMOHVmgA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so124789485e9.2
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 09:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796147978; x=1796752778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wrOWFk3uEBZy4g9cHIaVaSWN7N0Ga9RqPIj6iw8cZeI=;
        b=OMOHVmgAin56jJS0/DPW7IDo15Cr200yfGue1PPJ1rAlx+qoo8NZoq4XOsJLT2hNZ0
         H3P3kHcg9iv/hA6/69wRHe29eaPxM6f1rBK+aLL7zcMn+0dHXP8QCVLsoDPIpa3Gtv1h
         5Ygy1oiYjOALQAF/j+yL0og2os/gYNjVYOVZOpzmEy1sm8B4nqDJVmhtZzQRrwgK26fS
         9UFvJ8JhtvO+4MRUkf6mRnyAmmYiC1QWghBC9JAVCL4mbNdDOAW8x9ZA060UhUYHFl05
         Jy7M3mcLS4/+vqY2w42ZHesnUEwsQTCaqGGoAXReNT97ctG98jzH+Md8Etmla2E24CFN
         I9lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147978; x=1796752778;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrOWFk3uEBZy4g9cHIaVaSWN7N0Ga9RqPIj6iw8cZeI=;
        b=Zb8ZwL1x6v6ysbQ98h1fgBRvVxdxqvk3IQRwJHiIsfuy2fiN8W86X6ear4gQUIQM/s
         MDjO7ZYLqEF4cHvg5HnO7TMtKsBKetYxZTKTftwxIi5KbhghI+i3JKQJU3w69CRvoo9d
         Rut73RUjiha/7wfge49lAucZh9WQZI2BvUKVEoR8d0iv+apBVWTj4/84xaLtpgeYpocg
         2a+krfN6YZA5RIFvPOdjmhLt+8gYbn1IwSfFSjqEmd2dw9S8T6ZhZOK7RbIV9M5xQ74w
         gsq9d0qrY2BoFPsolb9sBVcLoF+pBKcq3YYJzwFeZAKHVeDjLorJNfYJ1Zj/cdRw8HST
         aDDg==
X-Forwarded-Encrypted: i=1; AL+hErGVOUZSwC6fqOuOgE/O5RCgiuV88JtWHVT9lUyHB7QGPUxM1UA+NpOjN35DUI1L/LekAuNjQL4i+k1fCQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/uYG61lELYDnYGRxra7a+3nr+1yFZK+fhRQhH79B1b1hk/DWKg
	n/t2IkKrxSDFaja2HPUpr2m9L1/J8FDuwMXqcTpLSrtZqFZMnZzQhyRI6T76VzryeyU=
X-Gm-Gg: AZFdTZfgOnYTO+/MaBHeodEbDGC4E+BcAMDuQMyE5VAMB8xA3DqSH4OkHWEjjj6G56T
	Jxx6S1CuzAJSRYEr22IfHgWJvu6eHipxVFK/lDlJdcRswfDMFcMiw5Bkdfemr3vBArPyxkcWbq+
	is43KUbNUspUi4KDteuwoQO6iLTYokQnyicyUQ3uPcRo9IVwaVnYsribIcjAYOZLGJKgRJCyqCZ
	Wfw6lSFqpHJzBnXDcc0ui+Meh4nT91ENUVqKZ0ZoXWX5xKila0HHIqcKmL2CtOv7rx1M3ph+rJW
	MZUGkpyrDKIo0VeNCdTZWcpnCKaPjENuJ2lNL79izUCpeuCRC2kSJ278b9VV0ZTuxHYL2YX/d3O
	i/5aNqQgbPDvVvLjULbb0zyYgNxXqm0Wo0V5UsEiS3DzUyCMCSDDuXHbhdNU3TKevMY0Tw5JumG
	YMV8z0YIYwXIc6tDBiqQpWe3o4EhiFaA4vyvEtME1ku0PSmo/d4qVRA9B2Lq4khj3rsT0LIzldp
	56PrxuMX/LJTGXebKt7a+LFuOB++/UrBr1lL5Of4FWdM/jR6l0wcfPkkeVhw6RB32WH9R84GFh0
	v8XKxO9goMcCqRl4GpCN82d5DgR72q+Ze25TjYYtM+y7+TJmcU1COw+ttnhA3Tor6/WHFalZcgr
	o1Z4azm5kfddmGg==
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr742048165e9.24.1796147978513;
        Tue, 01 Dec 2026 09:59:38 -0800 (PST)
Received: from localhost (p200300f65f125a080096efb9fc8f47fb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:96:efb9:fc8f:47fb])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1143875975e9.3.2026.12.01.09.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:38 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ola Chr. Vaage" <ola.christoffer.vage@scoutdi.com>
Subject: [PATCH v3 2/2] pwm: tegra: Implement .get_state()
Date: Tue,  1 Dec 2026 18:59:12 +0100
Message-ID:  <d9097152ce3956025da6887125747e793047766b.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
References: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2234; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=yut81Pj0z5t7qFmLzIdK/ZTsO83DuN/RntdVibUhMwE=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDwr9yerefWocxxHBDf7DhoRKrioO3B3gYSPy9 CWZQaGEApuJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw8K/QAKCRCPgPtYfRL+ Tm/6B/9zD6AW/DtvejYa0hXGcGomr0Zjgpoksi0nTGRHh40coRlkBaGymlMcLrXmkog1Q4zrNma CPlqwSc8L5zT1nID4AtTNGBNHVR5Fa9zOgg/TugnClFYORyc/pD7pOSkyNX+CwAXVGsMSJ+GuR5 PU+rLS3LLgYr5brXhMKE0/G/qAFxSopFS1Pf5KUpr/cA1Surwr3XNIQ+OJAdau4JYVw4ciFVrmd k629EZw2fwYYieqXP7n2DxH2ZYHbT88ZdZGE40xvKIhCdIBAQYB8q/AWa+P7GYvDmKpeZWkm9cv bmrCTCiKA7NgPaudLhZl9x+Mh+LXZtLKjWq9lw8zm9M25KPh
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The registers of the PWM IP are readable. Use that to implement the
.get_state() callback.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Tested-by: Ola Chr. Vaage <ola.christoffer.vage@scoutdi.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-tegra.c | 48 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/pwm/pwm-tegra.c b/drivers/pwm/pwm-tegra.c
index 804036120f38..6a3b8028ed80 100644
--- a/drivers/pwm/pwm-tegra.c
+++ b/drivers/pwm/pwm-tegra.c
@@ -310,8 +310,56 @@ static int tegra_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	return err;
 }
 
+static int tegra_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
+			       struct pwm_state *state)
+{
+	struct tegra_pwm_chip *pc = to_tegra_pwm_chip(chip);
+	int rc;
+	u32 val;
+
+	rc = pm_runtime_resume_and_get(pwmchip_parent(chip));
+	if (rc)
+		return rc;
+
+	val = tegra_pwm_readl(pwm, pc->soc->enable_reg);
+	if (val & TEGRA_PWM_ENABLE) {
+		u32 scale, pwm0;
+
+		if (pc->soc->enable_reg != TEGRA_PWM_CSR_0)
+			val = tegra_pwm_readl(pwm, TEGRA_PWM_CSR_0);
+
+		scale = (val >> TEGRA_PWM_SCALE_SHIFT) & ((1 << pc->soc->scale_width) - 1);
+		pwm0 = (val >> TEGRA_PWM_DUTY_SHIFT) & (2 * TEGRA_PWM_DEPTH - 1);
+
+		if (pwm0 > TEGRA_PWM_DEPTH)
+			pwm0 = TEGRA_PWM_DEPTH;
+
+		/*
+		 * scale + 1 is at most 1 << 17, TEGRA_PWM_DEPTH is 256, so the
+		 * multiplication for .period doesn't overflow a u64. With
+		 * pwm0 ≤ TEGRA_PWM_DEPTH, .duty_cycle is also fine.
+		 */
+		*state = (struct pwm_state){
+			.period = DIV64_U64_ROUND_UP((u64)(scale + 1) * TEGRA_PWM_DEPTH * NSEC_PER_SEC, pc->clk_rate),
+			.duty_cycle = DIV64_U64_ROUND_UP((u64)(scale + 1) * pwm0 * NSEC_PER_SEC, pc->clk_rate),
+			.polarity = PWM_POLARITY_NORMAL,
+			.enabled = true,
+		};
+
+	} else {
+		*state = (struct pwm_state){
+			.enabled = false,
+		};
+	}
+
+	pm_runtime_put(pwmchip_parent(chip));
+
+	return 0;
+}
+
 static const struct pwm_ops tegra_pwm_ops = {
 	.apply = tegra_pwm_apply,
+	.get_state = tegra_pwm_get_state,
 };
 
 static int tegra_pwm_probe(struct platform_device *pdev)
-- 
2.47.3

