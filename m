Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506101;
	b=iC9/lM8BgGJ6raG+N9vcyFUa5dkCSYUfCldKS6wfGdoIGDaVZeEdSIU4Ou8USFv76RN7
	 pxXYrjEQ/4j/0ak46+x0CRGlFBT6OIg/kLtUavW3M/I8j039wfrOhV1/jPICLX52vkvGT
	 nmllW4VehbggPMnRun7QGayqoCKKLC+x26eN1+UUEwj1cDke+u4NoSdQAvItExfZbUO8X
	 EVug+WbIknOOdhUQwt7vmHCUjsNShRw924dPWMchREL/lk7oWVGVsjZHB6Iim/igLNM/M
	 sWYKPcVfidJO3by7vPiYfBEyMnBPS91BGxcYmwL0dUm9asDpPn9F1pLu1osXRY85bbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
	b=qRuWH9/IWrNRWB9N23pxzYJgJotdzC/gAwyFifkU7DUvX7OpXYrDyImI7FVEXNqaTB9f
	 +tqJjF254GwnradfWnWqUDqcl9h4hlyr6GxyhuI5Z642mCQ676D4Ep6wUZYariWGi+KFU
	 BUZ9ntI7J5WZro/Mx1I2D6V8OgXtre3v6aNZgVtebKP639CPrx3tWoGa+ofdiBg0geS+7
	 Ox9buT0040KMe2NTwZ6Wp4g+VIerqnUTBbAItkrkHCG4UOUQKvXfPOapG4xYJJQe2dyJd
	 7qJ7upX3kPQLtyAi2x4J+wV3WoNwds+43RBRQ/2/py+lya5oxujEQ35Vp4LsCv7Qb/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1jaRlYX;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4FD606A687
	for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 01:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4FD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1jaRlYX
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86652a70a63so3893114a34.1
        for <linux-tegra@vger.kernel.org>; Mon, 28 Dec 2026 17:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506100; x=1799110900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=e1jaRlYXRFyHseVCZmWy9FSVwlN0lt2PKqG1xqu63Ydh9HnWhndXV/MKyQgdx4dPxh
         cb3x4cnxpn22en195XVFTk/YgSzkWqEGFSgMtp3aIEq6Syy41c6/JX3a5jLFzAo4CkTw
         Spoye/OEJdMYISi46E56cTi+UltmynkS4OOMxbzu3djqgyoXFyaZy/p0XoWvUswodiKK
         en8u29EBRAYyyA9Q1HW/PncMjxDYWP5EcNzCVd2lJgZFktqn3oqLIhHESLxldN5Lwa7F
         zofqqzfUbYsosXBAwJux4Akak49k6XcOhhTPoZ8uJPRo4/OhxN0ce4npz5fhYz+F5SHS
         buNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506100; x=1799110900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=Txrp5GM8DxKcx7cj8rnNlNt6+wRl7K3rQl8wA2LNFT7b5mmSd9nqbSLw0ZSbQ0SoWC
         GcCh1NJxgBF4gViVUM/bXgTNgazH41PAtqG9/1h1i/e3e2CBAGDZk2vSLHQWdAu5ewuG
         kaktEYR1YFEOQ5/E5g6xtIpWWPLNe3STOLfaCcQL782snZ4tV0k7s5eRcExm7VyDKNmW
         p+7NvwEXkhyTO0XVHzIEMQHw8klNaGxO7mNXPCNqmAprjwqLKPRgAhlp2cDBUpjNSFdu
         7t1zrh37GBN33Fhwoeum8bxr6FTh+LgtBkRRvH1+HFzXQsy+x/mE5NRkIeyQfzeG8qUS
         dhyQ==
X-Forwarded-Encrypted: i=1; AL+hErHR33/20tV285IcAU9nhJpWcbVZaO7oAdp8lyHQXE3Rxf933JlhAyZmQKQC+MZ16dwuj4HCWnqmta886g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbcEvdFwpSvIhtnhyIvuvy+89QRcS95x4aSrkkghzh9O1+tFhM
	yjfCGB17QAcN87OPBZY4/f11apIVXyqRjsD1pXW7g1v9SecJQBrXyexLceuSbw==
X-Gm-Gg: AZFdTZcxSr2yVlmip4byONsFuggbQOW+80amc+nBjjExVEM4StzPVTFq/yzdKTYZE7I
	12olSU8zVl7MofrYdoYzWYIR98munAYQTZx/U1QQdWeRpo2SC9L3rMqhZKjcoovqCzHRweyVZ72
	TuDqZE0skz2hpQ4LF0QVkqafjaeDzVRXMNJ6cGhN4duMx2PQVOCShHciyGWriF9H2jQMZJeZLTW
	C0UvOUi+O+YK/OF+X4g8l1RdQiz8MA+jYSFQKdf95TRlz7fmizB6828XzWcbOHFfO4Bh1ErDsVP
	WhO1Pe2TdK7GhscbYqjFBR6u8o8/Lp75wdPz/sQiNbB2Lse5mOouMRS9DCBa32kj+4lJn6AvkLQ
	LcDBb2yDVAN700/L17dggi8ah5Kk4AbR166kEeguePc5tlgMI452GFRfpDjs5nWEsHLGDQUCN2o
	RcT9ejSy6fyHbAG8UAZjUh+dmBU/HexWhH5gBpINVk377gGmhGbNZ/9+VTLW/4JRrJ8ZbSRkQk7
	Zb8/CRsJhcTEicQ52m5aGg4uTOUc0iBitPTNf1niMAUr8r3VyXqDIteC+2kdKOpy2Jt7q3PXe40
	SIGEAzZzOoLrIlXvx0CcKeLh9E1x/9q7MKfXo5NUVsgzEFpQuBY3seNS8IGzIjyp8csYpIQQz/8
	7Oe4BTwDKJuWTM7D1shWm7yuruC8epYRT9xEAgIWscZ3pLYfYxhYJw2fFlPkBcORC9yZpxf6nRo
	y5bK9Cx/ASVmEKzGXWQ9yiWgbjCQTwc5dE2nQocM4ZLcfvuMm5yTQnFS+Ka/uW8+3+2NVRxgEOm
	WyZ
X-Received: by 2002:a05:6820:60c:b0:71e:270:f45c with SMTP id 006d021491bc7-73ac49a25f4mr17185651eaf.31.1798506099894;
        Mon, 28 Dec 2026 17:01:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:11 -0700
Subject: [PATCH v6 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-4-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

