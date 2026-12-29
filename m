Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506099;
	b=IEYc9BWoQXbyqe2KvVAJsOaGCGjc2cnqjcMmEoAJwlQ0KdD19wsc2r/IV4YaLKhKx9Ao
	 VoONIlywP8NNm87p6joM/Zj7cFiueohIkuMKrW+oQb3QiM4mZOvWO50x4vYZF6uhcFNPf
	 0oTOjAWZ9SMxAJ8kowUsZdPY92Gizj8xv+hJHtC5L6Sy4ek7bc+RCLqdNtJ96FkHOS636
	 t7n8Iw05gFFRYfsGEM6aAFdaFzFmIbrLt5+v5XbZVwPSdwRPhTOcijKJMDa2jFt0+8aYR
	 QN3vRwa7ZIu7ZgukFx5xakjbsjEXWtN7Eue1AHLlYIFZxlW7YqShKu10rvxoQpWBB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
	b=0kLQmSntZiQns5hV/3HIvPGGFQ9xdDr1qSjhZaDQ5gcb2VcHcNDeasCzKjlwHN5sceMH
	 wKXK5ulKviYtudiSjBmpJC+5q3juFUPNzXFqPvDzO+7aOtTamLCf4KXVk+yJp7uchkJp3
	 EeIi3HiwZcZcz3RTvI4Dh+lfFvWAwu0zebbpWZTVmAsDTlKpf3q0irDV/bqr1HfKQ6uOP
	 LxjuEsYfSIwE+c3PPzGyfkmoUUcTBsofGFyibd+jni965WzGmjwKPGg94tk+0rTKAazsq
	 tMj99wzUiPgge905QDZQTJ6+tZytljmLsNG004goZgkgtMVXDOVguSyMTwZHU9vCRQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He6DZzJP;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99691606A68D
	for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 01:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99691606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He6DZzJP
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-721201be263so2720517eaf.3
        for <linux-tegra@vger.kernel.org>; Mon, 28 Dec 2026 17:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506097; x=1799110897; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=He6DZzJP0jZNAlvOyE/X89oKCsXhYp3ELwi5/2PK42GpZRS4NvSO2RLHkyEfMFWOid
         MDffM3CPBM5XWDkjVwDZWYp0ssX+QqNr1fA2XYdzvjgCJUZ+vJCQHmrbHWoAZbwihpzv
         miuhpHqcJUr7EMvW6OmR1SWaYURmbqjNWUKoBx5mfbh+FlJIRrJHO3eYK+A1tOaR+hld
         Q5vdmaBmaz2vNLo0HzBDGykCyDIVQL/GiB+leEYOpy/wtOp5nGvHxRuFG84ER6J9R6aP
         GFNIbt+fuSrSr2SdYQNt4ebpvU8G3GJvKgTDJ7rf1j7H4xdIme58Pd4UajUVclIKIhI6
         1u5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506097; x=1799110897;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=0lfdc/vF2t224rpfum4pAGArdla3b0WUKkNsM1bPDEZ9YPenj6lEvl1iNKT5YrpTiD
         fjTNclgOHAaNd1EXOyfyM7dbSYPMP+CoI4lrdcaVD2gXgGg3TQHuY7yRBiVtKGHSjwxY
         qeXsVHWGRgSoAhZ4kjGVjwgfqYscBjfGuore0THLSJJsUBdtNr+ToorFOlOJwtvT1vFS
         doPz3RAYCsWzRQj3/0tydkhDq98G9fDHQVwPhN/cxni1US85Sj+iICqC8jje60Kes1/a
         ivD2Ff7UUv/wSF7vbKc5fGeGawi2lcgAHSQQhNXw/oYWd5wgfXHud/WlZxXmcuFXhxqt
         ouhw==
X-Forwarded-Encrypted: i=1; AL+hErGUVdy1I8XwNJJcINrAydAlAB6FfJMjI4jSceJtNu0yptcpoACf7Ram2O4YrmCjhlS6EhuBY+jktFMCPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uENfXY51aqQDu7KfGQmin2i2IQYrdppbzhyJ+IYTmhL9lVJk07S
	GN3NeghMGLFDWz7qBIOvKSi6VDiCDfgCARrWpjtKkkHuo4UV4Zuf/wzSz4ltmw==
X-Gm-Gg: AZFdTZdJjg/KYmUEmm6NaXVei4gKNvsMnuCGcEYCrN/9jy4a2HtEfmYJ6iqrQhskZ/p
	wN2lAAGgh2ttqTJhwj0DRRD7DhMmEKYsW+d40nZn+EgtsQoWkDn+wtAlM8ke5Nksp1Ne8c+8llr
	zg2NyEzYfUBn/B+wTqBRd1S6gH45IFMsOs2o7F+OABV/LZxL15a0h+n8IKNvGumm9yE6BdDMBND
	C8XQbEPlm4blC3amcKz2Fo9JFar6HW7lMxlDEHj4wasZ8a7MQPZiSdpFDPgZqO1QxGyy3DvvOdw
	nLxrzKsQiEadYX8GKVIrFAst63UR+16SroFk3QyVVQTMJue86CgU0MTJUdfJ0H/Z0/RPAAd9EDz
	uCguwQKUOl2g3mabt5zmCQuuf8FQXV4FFt9rZVMxX4Z0gbg71JXyBZcCkNRQVUJsBUN3cndERQz
	71SxwAsRnlmOzlEMLP3vW+COjelQsyaEYiw9x+UQhKXyWceMyEqiaOAzIx1DOK3Z3ThcqYhYNH1
	xxKGHF2yNAgUxuwoEhg6Gs8NcFSQYdYQBxrDqpUmaieysiYAbJB1MaF/i2QlVdzcSxwGEe0Dbz6
	PA4s5QLyOcmT67+zG2HajzxTm/0S0lbEqqUi9IPg1IHszRSblqtg78duadf109bszCTDA6WxrYC
	t81t3zdHeCoCGBSbiGO6tlT//pyZRJtw0q3uKMuaiPo2l0E4vtcGpSnupmdEIV6Iw64py8x7RIl
	GaYfaDkczjVP7ndwxbXIWX3d9b9rtz4jXnrtMFnCmBDYhRq/CwDTuQPzSXG0C3UYuZ0oWOmJgD6
	mn1I7h/cPi3/QyBHsKWcnVCVw==
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id 006d021491bc7-7403e633cd6mr12848169eaf.54.1798506097611;
        Mon, 28 Dec 2026 17:01:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:09 -0700
Subject: [PATCH v6 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-2-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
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

