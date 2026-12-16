Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383562;
	b=M1uSGLWmuyYNO6i5/+OTqgMl5Yb2xPQOzGNtlCHVI9Gc3HUnnilxW7+PS4LWeKrVm/v8
	 AsaiZ0rrWhjJabOvySLZtmjfHg9q0gTAMz6tVrUPwMW7amxc2Y6v1X9ul1zRZ2a6iO5hg
	 FzpJKvIqULwcIqTXYj6Rs2uHQqv6w8x8xtTQ1TbxCkzvBwJTvjhZBkrtQfOx+35K8VVgm
	 cwIA1L8c+FTSaj3zTgO40Y5FVRPtlT5oLuTfBbC04ynNgMGIkiDu4HI6OX0+I+WX4IYgJ
	 2xyWMxj/fklMHtsbYn+QFNLUg+ETr1t/URD+HCVAMsFxNEpU6VXd1Jj5caMuNB/AGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
	b=cv7MDvuvfEYBTRBX/KCto5riCCyUNVlaBhi/WpktV4T9eiCsTc76k2epNagQ+BsFB+nn
	 Ya2E/DcokhEZzImDUZpxkwwbzA4NbhWgrE98YNdU5MZj5QdrC7fFMgmn77037MQYBM+If
	 Cqfzi2WBC/nmauJLrebj/pYpWNqflF9xbW/iY1MR8JDsFFdno7bJUkThUpFBBW8VXN3x3
	 MIpcNgKeCJfNMPN1YvibJu/J2gtCdPKmeJpv2Kpgqaedt8eFxo6KI+3da6azzjLkspntB
	 ssYfZHyjUCo33CG0ZZtZMX0QXsK/hXuGnCLyvJIO3BIrCuHjO7kYeiW9VnS8MJlbmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhsahe1z;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C99606A336
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C99606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhsahe1z
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4ada9579947so854881fac.1
        for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 17:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383560; x=1797988360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=rhsahe1zvIxx8o+EPbwkLHlw4Iu2h5a1GgAAGIIJhxA0EFMZDBBq0+llgaXHM3Uk7K
         EpCUOjsCxTecf1f5bDV9qBlA1CTcsiUgFT8dCfsgZ33ZkzyUhRXctpzgkyML2oKyVgw8
         5bhGQ9MLiNBXP2Li1xu8uZmh7kUrZUc6Msmku2Q/zxVAKqjfJRO/Vhlf9owVWAwTTUon
         JVc5TEXLikxAW1M47MNTk41oQLaWqeoIOJrXRZMC7bfX5LE51U/7jAReTSnctPk9R/OZ
         JZ3eOr7otjMPnxwvhZmN3EromqB1cEIT/FBa+ut1UUYQqC+8MJV/rOwmr3I89EkB88yR
         856Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383560; x=1797988360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=dVHXNmCDwU17iBgQIwTxqFGvvIA7QcIshesWaPwFSkpkLBhQYriYwKMLcHmJUBGgHZ
         1af8Ua2KllQlzSTmXWVA1ODwT1z8B97eMq2ivnZZ0uaFOz1UZYH7WIP0kuXa6W0g3koB
         uSbSlHfyZjM8Q2YLsvCkwhqDpaSXDJnxai2R2Xt+wi8+lLWk9encSvnGL07OCnr4mYDn
         ncv8SsyF9rOBi/rSPr1Gs2ODoWpvmnMm3YZEBsblDQoYuWqf+YdjrHdkMFB5yXM2aOIn
         QQ6J/iCR8puVY3TvFj+++2hiR53bmkYQQccqCfT42gtLWZbRldk1iYy8+GqNpu6mhZ4r
         vxwQ==
X-Forwarded-Encrypted: i=1; AL+hErHnAJyieobu6z6PagDr1gH4z1ItftlAraROME0Nujm+ragMuwTeNiWsYlF0JK0GD0IboSyTfXoywZmRTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwON0kecagHnnGrVtxEGaWf7di+HDunh49Z8giEYMA5iI6VKjq
	S/9DHNwEWAmLOGgIHcVluu1y0b8h41alcI+/Bqnk5SrKNgVh49b0X2IX
X-Gm-Gg: AZFdTZfWdRQ8KOr/mdDKqfq7qO+pzdGboMmvNJ5khrjGEdVG9idsLeHeMfmtZWlH9QO
	1Sj6SQ09EMZb9IUb6lB/3BUbCsSIRtrMMrg2YciNeMid6h2dXZAGRsu4js0B1UMhtA6odpMB430
	BABpVGS1EO91yv7tCvNAMK6MwcHlL1NMDeTwiX6PYpOMwPf0RnIUfyhrKfNUDI7HLmfmKcKJkXQ
	GHUj/1xsgLLx+iJ9yqencnUzq7pPFrVZBJIW9eHZHWeIlheFXw+MbTRfU4NI9m8RVw2fCJ6GzP9
	KZU+4fdMeO/HiKbmEZrRTuRnizNVvgHZA3AZ0EXZ3R1Z2zOqzocCZ4oiTmvGcOhbwZcwaTB6HC1
	YjxJBwe0ia5n9msvRo8IM/bn8F/CBM2g//aZD+dl2qwH+ohCwrMmqSgx4VUwymPuEzUA4cZy3+W
	rlSpteepMBBuBtIzWfX7X0Pg2OcFcEx2ScnklWT6QPdqV4Lu7cN8ENg7uCnlq/B1bvU3T23umkx
	XJDJBMhwdaMRFFqpPpTBaOwwEDZVdFwpGjCiyX+2ERo2ev8iRZbzjjI7BH/DoY8ucubVJMwCeYL
	r/pTiatbwd2TZoi9Zg15pULBpSMpwfcPluYX+2AqAsnuLRbGNd2JeJwrDHEjECG5PnSNhjA3eu5
	gWiXkJrH2UVTiyKhNrjBRY4R9pnlS2HHtYNViJ6puTnKCXSjTweR24Ln10wFeTA9P9s2qx1dBbK
	itMbVmj8Xrn2/JAgNdqVbiAcJ/HwDDJRcz71fNZSOVVpD2jYA0mKWuLcAfRn4/pOclCwmSZAQxG
	mM=
X-Received: by 2002:a05:6871:e7c5:b0:475:a1ec:961e with SMTP id 586e51a60fabf-50922f1cdaemr767635fac.32.1797383560501;
        Tue, 15 Dec 2026 17:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:19 -0700
Subject: [PATCH v4 08/20] clk: tegra: Restore the power domain only after a
 prepared increase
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-8-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If PRE was skipped or failed to raise the performance state, ABORT can
still change it. In particular a nested abort can lower the state
reserved for an outstanding rate increase.

Reserve the change in PRE and remember whether the power domain was
raised. Only restore it for the matching abort. Continue to handle
a provider-reported decrease unless an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..43bfad350306 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	bool raised_pstate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,15 +72,27 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->raised_pstate = cnd->new_rate > cnd->old_rate;
+		if (clk_dev->raised_pstate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) && clk_dev->raised_pstate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd))
+			break;
 		if (cnd->new_rate < cnd->old_rate)
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;

-- 
2.53.0

