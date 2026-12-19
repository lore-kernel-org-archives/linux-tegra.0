Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720110;
	b=yOBYBlmQjyTcKkTrMQwPT6+FwgUT3j0D4e5/tUvbm8jbe/gUcTw+YSHeAibaqfeeTcIj
	 46u6kejMbRHAb1W1Mq2Uee7zJmfi5q2KldxQJHm3h4gctuUIU57UrHyopGq7PNJxRt6fb
	 +6TgF9i3CNQzmJxJ/rFOcfWFklmwtHFcRw7yMRo80Seknt3hr0G0hRn/ZryKrVjqnjJcP
	 G9r8SGv/2Kr7kTfodMNHwLzrI8WsA5X28FLNuDoU3/tUa/mD5mfOcWfJ4di3+FpCIrdir
	 QQJGfrb0zHm6FjZYYwMz0M/DaqvjR2AwyxRak4fyCIMQ1VLvP68rP2potQzTDknG3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
	b=AkPQQxUGv55P4+iJlpVEJrZcuQ6vfwi7BaGHGYQbThsV3GE33IjdcaQCylGWE7N88dzi
	 ucwxZrf0+GH1fKK4ArDVNTpMw/dJ9qceylpIy4/6hT7Oks98lT+H09mF9TCv0XQojVnq7
	 I6NTghlTFxNtg6McTGpnDFek2RrtznoyXkR45j5qICybilAsSHOZbnyoHNVON9NKLZo7W
	 uyu7GZefZX8wsyNOvPvqaehsYOehj75W0ol9BvwJ79FLj8YOU2tisofJUrt1pl+GXa6lY
	 kU0hQXBksvHQrsPV+KfWUzkkN0NJVvs1fVKwvqInnF5cZRTCIvJrin4KerwwPTqCp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb74Sssn;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11077606A68B
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 22:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11077606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb74Sssn
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-847ac7ccd85so2729822a34.3
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720109; x=1798324909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
        b=Tb74SssnMIB37vAOKV9zVYmmqgs07mCzpA9LWcs4o4HGLy+m3Re6V3aZKcBj3LZok9
         esUUvC4Tj8V+65Yd47TWtlEdlDauNRm9uo9kd/8h9363M2IGaw/RzPvchGclkySDTPp/
         wd1056IOCiqGOFieTSbMCuXWJDqdkzvXuO64N5NErzAeCvR0WVD/B39Pkn6Q07NbJzSz
         Azsc/rxOIk0iHEpBjzaSmci3X2yRH96mjHMPtUSiaNRLUbJ+5oxPTMJVSqTdXazg+K+8
         OyKWmFIbzQD0CnNjpvE4PHOERZ4EIyjY4dGYLmcEzhzzgFg5fxJLR9E57QB5fz4GiH5u
         9Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720109; x=1798324909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
        b=m56/OoFw3t7ViDLVj3zMj2XT4JFSDc5CBDvgXnQHZa3DORCtko6YiqP+rVazai0gB5
         nzERBMeieBFOvJAuGPiAq5ucAjY5N+cm/bN2yFPT1CpZvK/lU2IWF/vh3uMxf6i0LeG2
         EhwNaqvs1uC553raTTKQnfS+3wYwQftCD/Mch0GRkFuTCgrvNKFkEYUU+IH7f4gujPx9
         SyGy9527hvYXsjc9rRTYV+JZY8Lt6sw4gfPb2lIDtgenThpISynxbH7wKJviQzDXKULj
         ND+jZtlmUm+V2cs96XkW9MYC2N5bQEfiUQaIyUl+zeQwdCEVlWzXhUM74VAfgfl03SEb
         y4ag==
X-Forwarded-Encrypted: i=1; AL+hErH2qNnkUxe/Lk4mTCgNAwFbeKvUuAXdfqejrV0IXZjtHqBIu7Yy3X2vj9NNh2NX86eqS6f9mvae3yXwpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqWJmRt+U5RGOymLJ+B8e+Qm8P7G5B/mVK8+zixJKQd4U16mS0
	W6TOtGKm6vr47nUuqNMyWPl8iiRd8mUQ7HfHzIEIzb/c3nCCuRNcDv4Z
X-Gm-Gg: AZFdTZfoUe9a+d+Jg52yTtD3AfUQDsw4lihk+t+Dizx3r5FZoiGfP0/aBZOUe6TMPdT
	EXPSC/MRJM4XgNh2cCPb7njHWT0MBy8rM2bMVvHCvSCXhY3wB3djVmK8rqnShL5GA2+fySZhSv+
	vuMN4csa6DxSKdKZLNWbFnmcSEtQqFLIE9JC/isj7Q4oUy0CYbfhOSNR1yuNuUBKO3GQn8A6MUE
	H7Rl9GhjwSUeNDqQD0znJER/tFF6n2BjJ9bkGrNbjqaa+9q8JC6be/Z2GmmAiWGYXJ53Ltk3Fr/
	5d2ByWJ4KnpK6WKhXeFWWOuyeGAYFKflyPLbZ8mdCqM6PBKuhbv+IgD+2xUsJebnEg/+ikNbrDx
	xbz5f6qEygTYboR8nIMEgKjgH08bgheuAkDnBPCaDOdB4B79d0YDcd0zkdpCaKtsBx9i3C5YE3g
	ASIog9P6Nd0kmCIJwB8EJ1d7sfwBSv5BImqFolghHWW+xtZQMXMTXHQA5uNP696QJhfCZXZrpL4
	BEKaRmrCSJ0E+pnuA8/DE+t7qLrvrfSyjJHSUw/xIMGRbjpfVSYp+DD3tb2qpR26fPUd55Jh9TP
	BiobKqZ7V7gIXECJ7Mp6daul5CKSa8gkI6RRO+86ldpnQwT6CoH4JjFI7VKSA5vvVQwKYD/MQCB
	YLaFss8uvgmENcuCoRvwNl6fobN0z5wfwh0k7/JI5o1Wyt7aaaYZ7ElgEBw8rOT9ZdCfyHn84AR
	7MN7qHOhI7L1xv82rC3o/R0yW8ldYxfAuNghxZnr9S65W7gh1p4x2Nll7z6OwU42kG09wDmc+F0
	Ew0
X-Received: by 2002:a05:6808:680a:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-58542a00ea8mr2536177b6e.36.1797720109016;
        Sat, 19 Dec 2026 14:41:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:33 -0700
Subject: [PATCH v5 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-2-7134c0b13e45@gmail.com>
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

A handshake or timing update timeout on POST cannot veto a change
that has already taken place. Returning a stop code can prevent the
remaining notifiers from completing. Keep the existing error reports
and bad_state protection, but only return errors from PRE.

Fixes: e34212c75a68 ("memory: tegra: Introduce Tegra30 EMC driver")
Fixes: 51bb73f93410 ("memory: tegra30-emc: Firm up suspend/resume sequence")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra30-emc.c | 36 ++++++++----------------------------
 1 file changed, 8 insertions(+), 28 deletions(-)

diff --git a/drivers/memory/tegra/tegra30-emc.c b/drivers/memory/tegra/tegra30-emc.c
index cfedaf96d1d8..6a90b9b26cfd 100644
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
@@ -772,8 +772,8 @@ static int emc_prepare_timing_change(struct tegra_emc *emc, unsigned long rate)
 	return 0;
 }
 
-static int emc_complete_timing_change(struct tegra_emc *emc,
-				      unsigned long rate)
+static void emc_complete_timing_change(struct tegra_emc *emc,
+				       unsigned long rate)
 {
 	struct emc_timing *timing = emc_find_timing(emc, rate);
 	unsigned int dram_num;
@@ -785,7 +785,7 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 						1, 100);
 	if (err) {
 		dev_err(emc->dev, "emc-car handshake timeout: %d\n", err);
-		return err;
+		return;
 	}
 
 	/* re-enable auto-refresh */
@@ -819,20 +819,6 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 
 	/* restore early ACK */
 	mc_writel(emc->mc, emc->mc_override, MC_EMEM_ARB_OVERRIDE);
-
-	return err;
-}
-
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
 }
 
 static int emc_clk_change_notify(struct notifier_block *nb,
@@ -851,21 +837,15 @@ static int emc_clk_change_notify(struct notifier_block *nb,
 		disable_irq(emc->irq);
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
 		enable_irq(emc->irq);
-		break;
-
-	case ABORT_RATE_CHANGE:
-		err = emc_unprepare_timing_change(emc, cnd->old_rate);
-		break;
+		return notifier_from_errno(err);
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, cnd->new_rate);
-		break;
+		emc_complete_timing_change(emc, cnd->new_rate);
+		return NOTIFY_OK;
 
 	default:
 		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(err);
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

