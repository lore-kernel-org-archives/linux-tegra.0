Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214654;
	b=mSFCbtN3w094K7il0tq9q4CtqTAXdT95fH03JgD8wJFOD0VL+RuqlBhTEVTI8s0JvShX
	 1u8ZKQy60RnHo73Zctz9pJj4GXWdOdnUlT3VGFDdxbGF+aLPK336ztqCqIzJXoUexIxjC
	 MHBye3yJrZQ4K2cN9nk21MtFV+UZIhYdf440HKU73YGXPY5lfWZKfSZs7UwwRO7HssJEP
	 BmXyN10OtQfLgPn6UR9C5d5OxzUxIWc3PHDyJzzEuapOWh3VNyhMauuxYY4zxdG3hsld5
	 ouLj+gkRZ4gH/ZcmB7DuToJT5ySMNnzCa64g9J/TYpk16xKTHAPIVjZ5Y+cn4pGd0xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=sFFK0one/gCv79VocgTw83YHsp2y1nrE5N2Y3r0NGRAMJBZ4r613z0VKvPILrgNRychO
	 dwZCY0Pe6OQ6nQq0vfTNXuZAMItpD6U3h9OZjbvVTnDwsqpsgvDTySJdkdMiG5zUWjFMi
	 vKrn//zF7UYal6jvljuN3f450D72NUkSxyAwg16PTIuiVTQMR8J+6J/N/+iWMedr0i+nq
	 N5FYPAhBAaYIiolo19KxRYT1v7MY1/7HyOP8wW6U/E3y4YoKCqpAHsMf8AF7eXRR/rj8/
	 NO/VkukmWkez2G8XnxVQ249h22y6U/epHDf9wuQpGe9a51eoFoC7Igp5TObWo960MMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msGwRJvY;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C5D606A327
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 02:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msGwRJvY
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57f16997391so1598143b6e.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 18:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214653; x=1797819453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=msGwRJvY8F1Ppl9XSmc/8aVH2ozSsQ8jOMPzweDpxuv18nTZBPimj9CtzbfxBZuj+d
         q0TXbn/Lk+jXhQy2NMjGpnqy+c1lE7dIznPUcIL4F6wg64SXxaKCw5lY1fgXi//sJtl4
         EWAhrXDpGbl/a4z5E05LJovarHERd6J24lkmpSfHUWgVi2evNkfSniCKLUpmeNcJHOGX
         rDDj8j373xPV2JQ8Gho+tXvg6xRM50sMuAdV/MNhr2zjJbhnNvuNMxsNKu5MyvsMCFa2
         GPwM1sw6H7a7gGEuSUZ2GP/mQ/VG6jIT4kpkyIWetC+cPSy4E6yXrLAUY3hXgCDPhav4
         KKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214653; x=1797819453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=1t7wyMPEbKH0vOYMBt4cCMSa00sze8oSalpFTuMeZpyegoKanYxMUgFZtICKtecYK0
         Cpw34YNhW+wmR6qqz80XTJDhb8pyOO0beSCDYD1xss+Mx2wPXpWZwCz8JsTMXgbzIZno
         EtY4P4EyB1y54kF1G4ZZwRsHuOktPAq5nHxirM9C96IZdeurQSYh3CsRi6lS61BNI6Fs
         8QidFmrqbHKepIvIxbJH77Tm93hSRt5f//Zx2H0LvzRUY8zjiANMkOuLm0s2xLAlhJVK
         QkdSEm3qEQyS8Bp0J/d6Zy3pbQM7+FkXG5cRmsckB9CC3WLI1OoMCz2PeNny+cXpS7Pa
         ii/g==
X-Forwarded-Encrypted: i=1; AL+hErEQIy3W/xub+a7Z0o0UoK7dtRcZBwBSWiFgMVWGzRyoMEGvDpVs3K+Xog9P88qjGY9NsupSXH+AMXstTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tSgAgx/PYoA5L2tFl/3sM2bPrdmKZQq1VGueFzI8qY7P5kVlI
	KK1RsREUgwJARDoMphEltt8QdezR2cpRDM8mdi/iFbIllj/c9NHj70AwiHq+JYUR
X-Gm-Gg: AZFdTZfGrpBi1nOV1qMsLcmC/gIblam4rL2qpx8hQAVJZzPRHcNotRmqwGRk5pOOTT7
	e85cXI5WbSlpmKtaI1Ss9lsm7gkEtEBKPXHXTWlvNrFDOZwenzLbitoxb/8VXHaH8zwgp2WfPw9
	4zP8wIcNPsDiDlkIek4DGudpH8/KF+uPUCDLgg5E+CVEX/1CVYGR/Fi4pnBHULRr1Z9Mb7CeT7B
	z82/+autTLtBWXO6q57hmE2eA93eZur2NT4ZSQEkU8x+RZ892eivplkWYrzgHzDuQkF/9afP3Ja
	Z7zsLD43OC4FLZ175up88mJ0bZbRrxeSQAek230LB5n/jvamGpVvNpVM+RwtK8BJ1cYIfSfr6Qz
	9m44j5OchUIOk2v9I6RweIeBJh1xt3tFEje6KSOcOqXgqjY/eCKBzGN4fRcAt5RgeMza6aWGmhO
	r/hy3QcZmj8F1wyBLpVKeDam42WwFxdTlBnHSRJja+MpBMEQwFJuKUxyGN3rEgwIUFcYPkSQx6O
	BvQPjlnOsqd8FwxVU8TkzQmStrdn4JWsn4lxqGB2vwZodQ2dQZtpNVfnz/+6+dcBUOPTuDV48/s
	/JWHUBntsIOLmBclagFZtod5NFo9XVIVj693nKDPPGLaRezJzMSIA/9OIfPhwf3i9tOn34hyQJ/
	cKN6GyU8zYuI8N5T34MbSy288/+uOzseGNMYOfK28IaSEWdWjHdLZ4CQfuGsUsOX8YRUFETietW
	xrPKZvyCySbBelhg2GbLTGwnpyB9vxmQjLNDT+hoHs9hGlFrmsMLO8laO4FS6w4aTPyZ/HyE00S
	MNf
X-Received: by 2002:a05:6808:c2aa:b0:571:a186:d6bb with SMTP id 5614622812f47-57fedd7a9d0mr6226591b6e.57.1797214652736;
        Sun, 13 Dec 2026 18:17:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:03 -0700
Subject: [PATCH v3 04/19] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-4-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

