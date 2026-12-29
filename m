Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506112;
	b=dAaM9RB77FW+UJxhLZnH5H+K1CUH1/4i3Ss4I3sSi6Nzp9Y+0RbG0YQrf6h13DEdQam9
	 DfcCGloMUTqklXQJUXhsUyDLXQslEUeHdF247TFq26pVj7ZjSvbv2+VuM/6t2owso6kUp
	 VLWeU3va7ChsFEdvoaN04x/Xzz6RcgFmchDapCsp/CQKlJlx/QluABJjgwYtGK6UPJfHp
	 +4GqS9Yyexhq+DLhWNG3p91WeXJmhfzxEEbag21PxZPZ2/g3HP5CA6vYRROKqrUzsHrza
	 iv0n7+uxRTaxQTFTOQ/mV49ojjRzlkYd2uqpBIA6q8FErdgjePo/dSfUiXMtjSjlC/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
	b=uRlXZtsO2hPxlQrCDhniLwrdH6180+DsKexxUozgTyCsZ2KfLBrp27hvlqBcSyTc7yCs
	 mzOHXNgC3MLckwXvayAVJSQ75XNg1xLmmv6H3M0g6mz45NG/CSBclPra0mcJK0GTF1cVs
	 8+FuslgwcyBlP1KBfabTRodfP9Gi15ZSTNXlqeqbV2wyrJA1v2u7IdiCOeh5ApMPD3d87
	 yvZ65xN31ea/j3xIGg25+EF1Hp6WoFjX9TnSBgVH3h+tMIlKF1mukFIJ17C4fLCp6KzPa
	 ADKkqxyGBKN5eYXvjIFYsKUFQY1FRzYGW2FRrEEQLQDgGCLqGk16hra71qpX37eRGTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLylAvTq;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1001860A263B
	for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 01:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1001860A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLylAvTq
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-732d3364b75so3238563eaf.3
        for <linux-tegra@vger.kernel.org>; Mon, 28 Dec 2026 17:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506111; x=1799110911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=FLylAvTqbly81NiQLrXb77F2g344hoJQW1fBuMazUm049oA6+7hiHQa33LZ+tAgWSB
         5MhWaOVTpk+tmbThgyTMICgDa3eWnJhtPfUYJpIZYjRuWx/dT1s2jbbN0e0Myq+Chrs7
         dNuvZdlDIqM01zX88GtqpXCTE8NMa6zuFmuEeisee2oo6XHF8avPHoKvz/kPsHFJk6LB
         jS0oKxu3eYEvZC3A/D3Xc56zYe/jvgitIyffufOgYv042NINhKdIyeSCvEmpRwUHwx5f
         D3SjuqHSMButOWUvzAygT/b7Lo9rqBMl0C0MIsd5bSSaq28l09x8dMr259NcrsUAsgRd
         ZypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506111; x=1799110911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=ecnD55/B1IOdxKXOR5vnF6XpnKzsPrj7nfaMnO7N7zcvtLaOf4W21VrCmbiPMOHCnI
         a0pxjV2xiFT7GmS70Drd1ufUbUW4ZPNcnzv17nWZ4hqBHRUZequFDTirpvhHhiX/Xb7G
         iY74Z/N6/3McrrhTlliJpsUIIQZhxPxSeYeWWZwAp4u1o8hdBME++eVST3aj1fC4vQvU
         yoSw7iRu0dzOJLkDUWXSSvmu3LQx5K4x/09Y9ntV7fPw8iWYJmiil3nRPzdJmLxxyFxD
         tC6Zqe5GNkmOUDjY2Q233b0tFs8SJbxL15kD3sejObaf1ykDqKy+2e+naHHHCuGGak53
         whBg==
X-Forwarded-Encrypted: i=1; AL+hErEQ8Dzp9JArihi13DE7dR4afVX2NJCkfge5vQuoIV0wgV3lh4fKUZydX4U0ZcXtcHI9LxCgnG7CWgcXJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqG6zB++yCOT99PxbWDIxRsY8PNLedVCfV6Acho7lyKYqTYZW6
	XG2xiEmCDB3fq8K2AuZqkogOYouOavfr1+7qjym1tdDmeHPx+oABlgT4
X-Gm-Gg: AZFdTZd059ddETwALrvs9uXkHbj4cBeOdA38pG+rc48gzgiOP+VP5XZjX1a81pccp0a
	MHq9rOlWZVFXsAAI6W3gkUQq/vItWv6VDQngNinG8cNREcJZBPrvZNmntdgxp1ZA8GAx7Vx88G9
	bXwKHsx4mWmjuhmfCLcEUsxeaS7MZkUNLg8XdGJ0FUcudEu9tUZZ0qMKI5yVYFmOzw4W8savUPR
	3e4/dM/MHxVT9vlsK/vgcxdZkNPz5xhSvvDQjPS5E8KQlgS+kffUVScEzhQcCjaeWL11VYgERtw
	VDQGxdeX+o1IL2KYYXPPp06aUQHkyE7neQtwbH/8gvgVxS+2YxaDftNCDknlnbMnvxAwRdLwvf3
	UvSpPB9RDL3h52MzYRfEiRbB6KhoitQerF3gIviQ47OsS/azzu+QgqII8GXIFdeOlifPdr8ucpk
	LK7WXvcnDQxGMXuymVy7u7rVHsoMEtakW65qhs194pqQJM/wGkFkujQZiUQZSCyBgZC4RbpfNKw
	043UBaxEKbQCz92h0xQj068wwglGQK7Kw9is1cVrLxNTFAEG5V4rFvzCTEQ1UABvpyARQztfr3v
	owsce9AhXk5iO/vMbxZIyNp/iHM3PG0ljXphHRDHv93V3FAMdRd9l/sHG6DAvhVBuz/6RD//6Az
	YinkInnoD/G53OGDRtFyGcYcDWXp9/gQz1tdCVndrRwgJQrZ5ojJy65WN2ENizKypsqbBY8W+eY
	mHoitGq9XZK9Z5+aHHsRdwgLD/UATEUPDBEPVLeT4C+NE7KlyX3q2Vrj0fu5KbI56ftqd5wxzUJ
	Spj
X-Received: by 2002:a05:6820:708c:10b0:71c:58fc:2aa9 with SMTP id 006d021491bc7-73ac75e3c6cmr11491851eaf.73.1798506111032;
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:21 -0700
Subject: [PATCH v6 14/25] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-14-711ca1c55cfa@gmail.com>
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

