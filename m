Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214663;
	b=J9QT3bla4F/QhqegeFU+eJYbn3d7m81EgCJy3gTXpGX06YgVzUgS5V55y4+QY2RdqriC
	 g5XMkziSC1a4tKnYHxFSrzF7ooOZ/tFvv+mzJ/rrv1UNkiOeffDySqPSn9z3weaOnNXmA
	 MGik6Alu9emLdXkyMUcBOhoJxJJSRVObTNeNYhnEmdK4iVtgEZZv/dbJ2m4n8Slx4zlCL
	 xOFPw20mM8qI5yseTm8R2eydHOh+MrpoKlvtw0ghQ9WNzmlyDQ3yNH22VmdZ5Y8hup2fZ
	 lyPcF6R5Q4dKqtuFiCRIoxx1kucegpdJtAmpr9jV6tPD1mlh+LuTxYzSkWfo6zl/9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=bfU6+EkTK8UIjmkNEhgBH1JOpsAHpvu9DCUvma1PvZdQ8M2IjhQvZmHmr4B/I7/aoq8v
	 v8vISGKV1zKGG2OeXCpeH98RmnU16UwL4utHd9oXuBR+Qq7d7GUhy1L77Ns0Rk9f/n2hg
	 1kZ9XEc7nAHFShE5O6R+ndyg3XX4kbov+zAYs3QMwgmhF//xuHYzJ7Xw/xtyJYrP2aXRT
	 RfrWx1Pw+3gSpv9gI8rYZlaRfjxwmR95wxEi+XvlGfkiNmkkm47NHrBDy1BkMIAPt98Xj
	 eWERMyVsXrku3znexfFg2SVvsCB/ixJsuG0Q2rcmFqI8xnzyin75YTRVT4c/YAyFwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abtt0Mhx;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBC9606A6A7
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 02:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBC9606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abtt0Mhx
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71c03f0e077so1225863eaf.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 18:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214662; x=1797819462; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=abtt0MhxuQbj0/hT5XN7Om7C8W4VzkadMiveuc9GSSGAjNjumbDt64nW+6xu9Ck61c
         YgmL7euZnk+m5r4dj76vY/Lg5Ettim1cFR1wK0YQoP1Zmt8gvAfUzxAWSAD0EBK1BUwZ
         SZxfvQZBhGjPaWiBs/mLaQ5s0ecJi1B0ab9tmgXRbpQfFMvp0xMdxGoPz+uciCP4T5t0
         9rSOTRGE4xCi5Jpu4FN5c3/R4sLftLrnDjx/WJ2+pCM/j+g79SZZTbdxLPH4xva+IlFx
         t1PR35koYA7aqlMk+qSAMl819sr7M0lPt/Lqk8EGJ27Z6sMW3QykSKxPzWKdq2MTxVXg
         x+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214662; x=1797819462;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=LQ+4npTqdSmyJk3lSzFOa487VTZZlwLQBtu00eh8RcbsXeK2PEuc+fJOLeaZJmo/H7
         p94BTUo6HSppdbE1r/1Vuk1p/jd5PP93EUv91OsQFkua43i5/c8owJmljwNEjnhN5i6f
         OTnniiwMReI9sPyqMjbqfUJwhVItCiuFoxCRQro7ERk6h3IhwYuM3r6IktZRznjkJfdw
         kXn8chaKOT/Uf3hxQq1Eaz+LLL2EAhpqvbKZJ6c6JPHFza9E9T3yYD32yCXN64Y35x0a
         W7Lw79VK6/vXFQqNHDCY5Ft2x09X0PIVThWTQ/kqzfqKZ6Tt5JliW3EV1N7T5HXTM7uJ
         609w==
X-Forwarded-Encrypted: i=1; AL+hErE87B96Jok0Zhaqz6yJlaWjtoaHKHMlNHRzsUfPIQ6D3HLZQFK85Ov/rOoUN7Ouga8EbtnWL7yY7LKeYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8m+uda3ms5Qjuh7Ub06YDdL/37h1MUcG1R/cfHFRbVCIfJlXGc
	EEnbaNgfo8PV+wHOjzsY7yFgDt0+1cgxHyre7fuVkH7/asTUnUYESBPW
X-Gm-Gg: AZFdTZcm0jv08dTgAykYMyFT/ivCptmY7Me1oPjaia5ILhHgZLKRblOvh9/OhAh2AzQ
	zN9PPJHPeckX60zKpKACZvUXGJ4ribY/IsqHswBwwTwUuTx4WVWEekd+v1xvCg1sWxn+yeO4NzN
	4cgs+EnIhGMFPXNvzpZSD7GW7zyaWL2LIIIfvvryokauv/h8QvVTNzFORO9leaHINpYuJnpogno
	E53X8R1onoJmK5hvo5FLs8gTXGLmJfs4tpiHInQwMVyGOPvugOYf0mx12F1vvO3lDWuzJBx7CpU
	to2czmX0cjDoCQ7KDgoTK/Zha/3eki9MSHMiZIo1GL2Zl2Aia3mYQ2OFI6hRVeSHqYXRUw36QsZ
	MUm4kJvbtGgwGITiS53AlGKZ0RotaEtU///kJE27hWZHFL5qwtqeJLUyd9jXAQzBF3DFd8wDqC+
	n4cIUlUR/Z45t7oB2AjAej39UWuHtCUv11lFncPkJhlDhDqOhHJRmyx4gwVTaQEG6MaYusDy0UO
	x/tdXM5rJE869doGnDLsp1hvUdAsORmHQPoIztsrP10GkN/tSAdRhpuma5Db/OrRul5lPjnbgae
	7pZVpHzJi/Odk7jcolXY/l+jj0gW9Ek0MXeQhAqQ5M5ykpUF9qCvVyV2v5aTqvuADXrWNATZUk1
	j7g1vR2wj0EsYIfrCPVWNaySiHjEgYafCTouvj7FTdSMSjdNWpk13gk6o2jm1eRMIz+4zRnoybt
	QG31l9+Sf6wwF1Kd+7tw5VDkObBi//ygtP4Cj+VVnScRjMp9rQfaPL4NBFgo3vwUTNqjhM5uXhg
	lY=
X-Received: by 2002:a05:6820:61a:b0:71a:f99f:e9ca with SMTP id 006d021491bc7-71c623f619bmr5202111eaf.70.1797214662271;
        Sun, 13 Dec 2026 18:17:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:11 -0700
Subject: [PATCH v3 12/19] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-12-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter De Schrijver <pdeschrijver@nvidia.com>, linux-tegra@vger.kernel.org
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

