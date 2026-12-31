Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678449;
	b=CfTKaorTsLrSNUQxPFuuAh1D4BtnDLOPPKSNgR/vNzHvm0+rIPJYqURmRnhZrKvCKYhf
	 jjVr2KfhNMF3XFMm22pvNQCn8iCb8i0o4WHUmBHzzrYM3ZvmAfy7n0nCaLgXiLrs6Sep8
	 q/Cs0bQVBieTj5gZhX3eMDHAmMMjeZNg9l/nxGMY0xrD+euUSxd0P8/mqgYijMfDrqVSt
	 WBzZo9Q4WruCzF4pjgw3n2eWhqv/EoxXB8/X+6UGsIkRMCQrUWnVyd5M1A2f0FavaJaZX
	 NSblHXAklVQOqix2O98I8KRxc9gGfSOhJmzGljgVTaX1TgFfNKpRjVjO7Rw5aPnbd1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
	b=Ec1gwpzXE0UZhzI8sbzAf1roeAuzs8fd86uMaKPm+6pJEEQhfZiZ/Q0A1VzS0JP5H3xB
	 MveLkWsLNLaHE/t2nGsYnXDJdaguiiPXyycgmWy7t215gUp0Gly1cDPotwdI1nvCqIxxh
	 FewWTdTgMrVZBIGT8klQFIBNk1Ew5Jjq78gQXuIWkGn74bVeGYYkQ5b5MeYEP2z64vhTR
	 pZhqZEQNxsyt0LpNtQC4llRbylyZNIEkC5Cj3RShbWkSWjUE6Foe8b6RDpWJgjxqNYSi+
	 7H9SGIFtvtzz13VrjUzVwBVhYijAa5rK8riylei0zFaENa5Qhv+iWxcpDbKRddSxH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOaYcpAz;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F295606A69C
	for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 00:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F295606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOaYcpAz
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-592fe8f457cso1947424b6e.0
        for <linux-tegra@vger.kernel.org>; Wed, 30 Dec 2026 16:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678448; x=1799283248; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=gOaYcpAzLWFohfXub5o4lQ9Vl8k6x4Nl64UBhlh6TvfzfktUfhCZtfwGny6TBl8LOs
         zcRWZjiqf8+AxVTRW0G0v9iK6wNESdTbtd6MCF5Mg/l1GtHI7UCwJDXIBQm9Yjh+XkdD
         AYODcamTBkr1SjWR0Ee6jt30gS7G4oJdhcqURAH5jFRF95vL9zEmqCMDR4577v3QMXMI
         OqjlIvvMMSWNX+vqqT30tSY88it1nAoSmpvTDY8F1VRxeOcoQM6pF7RhR8qNHvr6pyty
         yXUUZedGmK5kiV+4JiGxsWhOR2fulCXqQKiB6CFLsiC6Q1EYeN4DLOMhNmXacqITozoJ
         a2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678448; x=1799283248;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=iGKO9JsZHnq97HzCsSeDrb0f8kMgVm9STHTxNmqUx8DGcdT2qUapxyP7Rbl8XTlvxt
         9cmY75f6ilDEcAoQCPO9zd3dajJCzlq83fw0zkljaguMgdETGsEVcrhgdwcl2s3aeWhQ
         Q70q5p844D4M6RWxJMYapK2jrqqO/1EQq1umYs2wZ3Fd7VNCltOO5FvGIx2pIwNTl45Q
         Zf9aQYqesWYua69gzsweGfF8XC1njWdVQX6tTALaE8ZsTdxINgktScaShrYHAqkrr69W
         7ihMcKmZ4QoQ91zt2wajf5AsqjT4SrZ5GvRuDlcoZeqmV13iQn/R5bI2jtb5ddXYpdoa
         ArIA==
X-Forwarded-Encrypted: i=1; AL+hErHB9V9qQt1UHsCdCfC5DfQKUAl+tsOPCpXogfaFqW2Y+CWCcdvNIWRqrrMXe+gJTovyJDe/LAJAk3QReA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1lP0zAokWOLuHAEmXn9MLlEkCe+65pSxnPt00dlD4qAdbzI8M
	hdSmmDZ5Uu4YhzuFNFWJnIIVLXaCkho1YW4Jv+Uh+YGX6dd0FvHdY31u
X-Gm-Gg: AZFdTZcPdh1OieS1P9t27JF35d//ixMdT/IbOMQSCk2ofYLQXccOkEmU0vfFUBsxjSS
	Eb5PpBKkaPKkoqa4Ur4eS/LX2nGPJO7Ow5v3KWgofkbVuVwx2Spebh+jPSbTq5ayTuXDjg3mt8x
	ZUcN/xt1Q9uoJd+a2q897bvSoWF9bcxKLSy0n4TqARtXlB/HvpWUMkvra0dv96yp7+BiEaxxH69
	g40NIMtXErak2SeWSjssXjLXSgaDgs2SdbWmDowiA/8mDLTzXNTWmmXvrw1VLI0gZ+4FGmA7ipE
	YuKDlgIjMkaU/JO/mwtmjXkprUDiLK18pkCaIMqsFc3oQCBEc5Dp4GhM6vpBRENID0y1nXlbO3f
	VfRUficmcVBAUxo20OtyoQHHg4M6mOAgleJwdIIjD80gWVxXos2Z85JNSfIrglnjrfzfX8Y0LXn
	k8WU+p7j0dYNWAPKhwqpGTk69xw5w63cyBsYFZmlE6qJLSvVID85QyBlUaIU5i7elTkyKr1Zcd9
	qmUxABO4tTwbDdbRobdmkKO3CI8thUuHuefXd2AVXIoyM1K3fSqH7Xl55eaSr5bmKAATEndw2Oa
	c6wWe8LqiThMmJ/Mydf3AJlTAL5/msxMea8zwHA5JeThxz/Sxt3PR0JVoCAEdKdqLqI4ki11F2j
	kK4y7ywJrOyK3/l6+2pEtEgfeYRITMXOHC8tco/3ihLZO83SMoCW2nRC30wkQPIrDW7Vj5+IgBO
	n3ndnwz6tk0bIwzp+w2fQhlQhj1xfvlAVwLTsX41AhxAqKcZqEfxOuHmVkevfY385Z+nKx0WRhl
	w439vq+VKAOvBe7rH5VZyKM
X-Received: by 2002:a05:6808:15a4:b0:579:f58e:bf8d with SMTP id 5614622812f47-589a2728f5dmr22346711b6e.20.1798678448590;
        Wed, 30 Dec 2026 16:54:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:31 -0700
Subject: [PATCH v7 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-4-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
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

