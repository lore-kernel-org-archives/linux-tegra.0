Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383570;
	b=hfqxlyfbNOtnLNeIZcAAnvGFtD1+VsOKbqbAst0oW6jiRiIqATcjjhQ0xq+TkX7A1GGo
	 FYe2gCAhsXpLosMbxCnrCHmrWOab7jBdAerqAH0LcxhpU1r7VoZczi/S1HiEnIu52bWvK
	 AfeoA0q71vIZwPFkhsIfgJtLHo2GQvQCxFmPpgdHKCalvtKHeEuQFDfu9JpUXqOkz5xWh
	 Gvb0f9hFkaQDiK17TMRJ4StkJMCrz8bwjWLyRz90rTU4zdie++MJrx2ik7lfnxh/hvC6f
	 ECtTE20cv77NQ2Mkm5WZHAQzpoj07CedhZXVKEvFvZHdRNfd4NmmOaI95weeD4MHqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=J06E+BlFrlVaQ6xJBixGw0WcOw1UEBIRfgvC/gCHly4Yslfmz11O58pgkT6Kh2acHDZR
	 ++iqViLfSpIFoDajM53MGCZmgf82+Pl1HF2xi9XWMHhDK+ieW0owwUpDKG51ori0kRypy
	 pFnpCRAgAgj+6tiXtGcO5vgWxBxc73Tynl0M6o5KjyoP65wa4rYp0AjzosdIbikyaauDN
	 cTBSeAp1njs/kiswXVY8R88UkgQCPXQKM7NHdLBDfjejl6xt6mjgDr8r2wtZECP+GkENC
	 YsOgc7bxWBin01BdhMPafcCN3U7gx+uAyzxatPE5AMIqnlwUOBoxW19HFdYFfqq2K+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2IeMAH;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84699606A33B
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84699606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2IeMAH
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4ada9579947so854950fac.1
        for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383569; x=1797988369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=tH2IeMAH3fGRlUH/nb1DeJI0SR7WNAjvve3N6Mi2nHhiMGtaokLZZvLSPGEx97cEDE
         s9mYmSlJUCfgRGMSX2ZwDBT8H/x5eG+QKbJSaH99hp+RVdTJLRUn4HkSbkCi1c2YMRsJ
         OYx9KLXi/+oQ1jSuiORlyi6ILabbeRMQmStrlRYOK7N5m4MdgN29qcvtKto+fKJnXkvn
         BwDh8ja70JnfXPk3w/+P0RKAg0jlcKXlSYED44SA1J7XMFi2QZbIBzRmYBpRZ51hKvav
         YheafQF0dPlD6SfIPhOBRfyVLdNiJw/USJVjiYCmPdB4eMEdKmGUW0rLQFw3GSi8cbgB
         Cxvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383569; x=1797988369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=HxoinqsUL4v7OvKswhuFJd/vmJ8UODod9tS7m4LQ+nBWR1+HM1Pzf5zjFafjhyDPnd
         cqpAAD2S+7Uu6fF9zXg2BL4PFbekHa2Ixa9wOX3vzWSfMxplIlFUI0mE0zPrsyS5QZi1
         laPUwChV50xWC+NKTrWcfq7pmXyol6EeqeC0RXsR9ke43BIONNLDNk7ZMBtLmvfvBYQ+
         67cuskkv8Sk2Oz+vbvR7aIyF4IXMQVaTW4kx+NvX1gECpQFsJ9c69Bf4rq42RcOH9mMI
         i9rIEl5eKGsq1py4C1gKIyyQBIiMli7iP+yRqf6d1LvsxSp4mTa6jU0HT3gmVrQHpkKl
         xX1w==
X-Forwarded-Encrypted: i=1; AL+hErFdrwgGxWQavxo1LO+TB+3smprdOhho7mNQTXyww/peyuY5RlQ83uDLMmv177ARzPhJ/qFyvrVgppStyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlu+xWgBSfCZ5t7zszxTYEYxozYrhN2UKYnf8i6R0P8RTzu1Gx
	0AScXERBpYgJjkmM/FkcVRk03gGeZRV49kl5kWEunUS/4RX79lqRKQQyQFa34/taMdE=
X-Gm-Gg: AZFdTZdjaTGZISvXg2a8VcpFfAqKUgIBJyUuqhwtn6fhHVB7eM/E6h9xViYhm6OLssa
	wipYPktCsjtQlZjZuVtzKiBdXEpQJfETSYYUIoO0XJ+WQynmiYXuiJjKbVrZBLPmy3OYHROb+Y7
	6wTqCTY2gGK3jL8XaQYs79yss0owfpVCDNA1HgFnsEHA7g50hcs2Ekwl+z+ssAABLndsA9uZGob
	lwJH7X/y2aROB6BtqwiU8MWCYcK/lGZ/RvGv0T504IZkO2hqj1UGSq7PYA9geKo/JV5FEL0at/t
	hL7OZ+0l8tSZu11RozhX2PiHbSow6wSqFz9JeOsAwxEsjgpRNGdWxUpGmnBr9BUuP7V1wEiGE3U
	MezR/s2Kuw08Em7yYvBtQfTmALEoNo0AcDG9dWgU/Ke/0ljyyVJaXxZH4qAfL+xglP2GJtvSUzN
	qVoJ+d2ta83uIK4hLlaLoBDa2lUIuknRmAbIadLuSfbGqoownxJtS7qqihJ89jfy9IXHx5OP4eu
	ehrHxvx01Vx8xGME1f9sFVkJn+Ll5Pwc+mc7llErHE6wZGFWDkPMDiuh3LqqE4UwIS4usi1ZfsM
	xorRWCfYOVK5BsXNXiLaFswIkGFTfn4/qVMsLEb8tZvCyoOFHsMTYmx2awXeWjW3dmpTmkDYsZE
	VynJucPpjps7uovMNQfwVraPDFo7KiATvzG0dR5T54FYy2CZeYsWU4KjiCZ4rGSNnB4lgzKvobC
	/KoEU32YwV8JTjuZrmF3BlRKUZEwORvoPyNp89qqZqjc2GxsthMx0dRnUBg90VZl3MpcWKO/cTR
	tEHT9LVALM+08THNsnaHZem
X-Received: by 2002:a05:6820:1693:b0:71a:17b:11e0 with SMTP id 006d021491bc7-71ff3e0fc1fmr544799eaf.42.1797383569348;
        Tue, 15 Dec 2026 17:12:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:23 -0700
Subject: [PATCH v4 12/20] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-12-fbef37de800e@gmail.com>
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

