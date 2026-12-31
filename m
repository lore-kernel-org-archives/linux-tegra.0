Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678460;
	b=HjQrQ/QX0n/Y4723G3g0lNNZi8O5Kwz39wOhF3qZHi/Oxw63tlqIGUpEua67qCr+oHv2
	 j5t03lXuU8IGv7V9a55fpxKF0Yp2TlNmHqox/N3SjlBV8MSKT8d40mSkcT4CDhIczzYzG
	 /aaqjTBOYF0w8qlhmnMFeu6WOSk+tVlpzlOcTc7bimLloYOEjAmwipegnuT/PKa7EB0xN
	 03T2ZMd0W3UhGcs3UFDopO6N/ef7Tfz2HEhzPViHLzHm8hckUAo2bv17PKFZU0KoO3y/S
	 rLJHgUkW3I6K6RtYcivleW0hKaXteZz7Y8TzceH7xMmOnu8xuW6t6716xaCk7+KD16w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
	b=sGlK0ow70KJQl2ElIxhHHFBftTihQOws1td8ip4sqZCPyRisGccURM+Olji+puNFY/Yb
	 xYNlO9Lvi7Mw8mnPyFJKkatQGmaoI2iZYuF32hazA92/hbiwQ+Gi7+KqRzFHfjDjVDT7V
	 zhVMZYthtDV4nbPgIyjF9rQor7SqUgXgX2aPlgiIg+HAmf/gIj5WM2FXVaR4WsdP3XKrm
	 3aLtyyqvgjiLPV1jW4H23lzbNd5UcXQwobNmp/wl0pwR2rSxeqlUuiA5hiY/fGxrh0HLO
	 VHcc58QNMGMlnd/ZQE2rfLBxwkdDlqAhwxdWyklNUAcSRhltRulQqB+J8LAAiKZvaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZvie4ta;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFA560A2627
	for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 00:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFA560A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZvie4ta
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5864cc3a8beso4659887b6e.1
        for <linux-tegra@vger.kernel.org>; Wed, 30 Dec 2026 16:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678459; x=1799283259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=wZvie4taUOw8taviH/0+vm8UXV/jK/0If4e42eEJBdAVXQdibZ6rFP8svqdQHHWWbh
         CAilXpBkOQL3srFG+Ebr7NUk6kDfHBrAceNR3PHg7kbEEaTsFrlN0YQlkM9W1sK+LMyx
         3NBKjRT/5QFgz5U5T67Y/i4Pyby+U2ggwp7cE+WZ2ubJOq342cxWHrptt7YTFDjvFlPg
         X7DbLZmEPrT+0NUxvqIFUQKzQrKUiCVlNAkLNDJFO+VW7xMHqJ97XQ5vz6dlPlS4gMfG
         DLOxT8eEjAIRoHtc8dYJOW2gf08ljizxhgl85DPwrOWHX70ydKZ1pLEXjrtWgMkZ7aGP
         qdQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678459; x=1799283259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=j10vnZ4YKTpnlU6rox00M6L0fpppCXlGoT3aXq6tX2vUrMfVAzgtpaRpTb96L5RKsJ
         rceik7apZz0eI8vxs4hEcSVr7w2Xlhev6WPfzhEX9BSG2mCryt2jUyv3yZSF7HUZkrj+
         KrSKuPgVqnPc5kvrlrSnUnXvb8s4FoIUOui6FKTIziTSt0KSTz++ZCpQJZDO8RvK2++s
         n+zSxTC2Yd5olbxNjUHZLR2AQdlIixNKgmSSJpZu/TAKvHroQTiiQwCwIP7pceDS0B2u
         8YcJvvqmGv+7YBcngRMbO2l5oHS4/fIM2f91J6+QCxIBp06UAbYXQ3E+0NhTYjBbsXki
         VOrg==
X-Forwarded-Encrypted: i=1; AL+hErFs88Ortqmp4VbVhGI3qhnp3ecBRw3n5qDQFTnilioDXCKS0iEJJE9zTyTpoWRojuBW8x2zGUS87JOyXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+tV1MTIwEzA9LZ7D2a6xb5lf7f5PTb0GvFgLpCiQEjB02yrK4
	Sl5+LD7VL6TLzn5Lrs8BCTW7bd/Cz3IOFpBugtInqvUn5umlTNB26KtY
X-Gm-Gg: AZFdTZd69pRn2L82ST8gbBsYdTVkaksug4u8OQmnYBLV8B95WCiV5unAlUrqge6vPz4
	chetSP3GDcvMDXmYMuB0kPOrsWDIz58R5xMgUt2OznZr7jCRXYotmggpCjddu2kQQ0GqVj6Rwl6
	uCBDjpCtaax1EJebuRwEDy+8ZtthzPNjS0kZ2y01Bu4bgZ0N3s1pMOdN0ZL/ryeynoZrOgrRz1D
	rT7MVBjcn8ZWNLOCrxFpUDAY+oQ3HaN2BrelvjFhZUe2Ij2CPDKT9TwH9JwHF1LA74WswPAAlPn
	hblPSoDKc3qQMHW4Tb3yHbZLvda/vdIYyaj6vphfYmQC25FuJ/BEpuyb2kH71TR72/myHD5g47e
	Qf4A7chP38mGORHvrJFwTSl+ZZNkOSIx3m1ehvvjUmBVw3/3h2ETILCZvoVH9qF3MEa3zmdkKLL
	GOLbBe7iqp6HWC7Ece/fORZ8atQY8JE3OEvLvm4LAm6DGDNTuukZwXVfoYQ4T2LYNbNMF1A9Vf5
	g90Go+z9oCX0JaRcck0+etWR6tYXt2IWnOJV7XyJCOk7NaoEN3yVudXib4owq44nvzkCahvWlLW
	hvV/xEukNTCQgVXXCwgr7ocebrH6CsmCKQFqhW7GHGebKiWsm/icTb25qeWg7cbPRYcXDopH81U
	u4tGX0QHSftql26naU4/HBusmn8JrFXwy8CfAsBITuYX6u9RJ1xsRWXNzJ/gqvDyKFrm+PbmGB3
	XtReqcwhq7FQUwJvRBUhZwME2KGje9xr9U1Gzoqg3rvyxi/+VSRXGAwM8EUylxwYzTM5Lf4fVJy
	e0=
X-Received: by 2002:a05:6808:c122:b0:580:3236:674c with SMTP id 5614622812f47-589a2d380f0mr22211080b6e.25.1798678459409;
        Wed, 30 Dec 2026 16:54:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:41 -0700
Subject: [PATCH v7 14/25] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-14-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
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

