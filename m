Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506098;
	b=v7frU01HmtOEjUTjdw5hM2WEfrb9Wtg4O+76gXDx5G+PSPMJ+McxIzZ6SVQlmV6cxIoq
	 tH8z5xLBBMyDyIreTPccfYKF1JXfdBpQ2V98y54XC+PMsKxfJxGPEsAKL1YvOzjxpjcpD
	 1fsZlRNGvlYCyC5aZxtWiPFe1k0JBtMWd5av/2zJHHZSKm2u1+rTiL9/LqrFPeiyVwKk5
	 gtOs4hODhFAeZnkL+SAmdVfnmsBKPgrl9dvwG2ikt15/JfYg/pvICoUoK2NmjtEbacK+Z
	 j/5R5Oa+b8FVKG0SnpLDYMh98jlCFbcEPfncxmFHegA9aQT4YurtfBm95IE7/9fzvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
	b=HatcTCasYJ5weu+SL5qY0hyOHDBrgflzf62hIAVd23a8+ubaNv43ignT2vvEabPa90Vn
	 HqdWlSnbG6eJJHMguoIRPxmUkyxyY0Ih7KzEOayVeedh7Lwsg8nJEdiDhZwdjD8ws5HCa
	 ypWquZoUJNWbg/zdRVU57Tv8pjfrdQl9436aqzqmsX8ICk26owE8XEPbSgR1TnkFEH6Fn
	 SvkNdHnUMzdeJVv3r1ExzJNMFopdBAw/dzvfJQLBClfSB0GYh+TBEHZ6G/RWVXDJw+gtN
	 jX0LmgM1Rd5f52REqmomoJLssUxj5kziXu8yrz8tG6b0LgpTfjMoGaP9GFUB7hzBU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5f3btPT;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76EA606A68C
	for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 01:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76EA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5f3btPT
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71e022635e7so2914236eaf.2
        for <linux-tegra@vger.kernel.org>; Mon, 28 Dec 2026 17:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506096; x=1799110896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=J5f3btPT/gAOjnLw/EQiTgCPkAIqmMgO2LSkj2LMbM2WUt8zgrecOpREhbzHI2xQHx
         qf30Gf6Jd1cpvv2gwjQliV3rIOD4pzUS5rogqQeVfSRlmWHYm6FXtOGJzBCzlAmhJogS
         6w1nChRoL1sEfRUCBicvgXmKg+/XMA3l+YUqmD8/rYwAq9KALEhzW23pJ6THlGuHaQD5
         CC+s2gblZ2ieW9mKt1sxekLgE9B6hLVp9mqi4ygBS8zYkTIskp40HSPUkIk+tMQnhBhx
         gebHBdZPg3DbFUfeN8NZK5AYz2TRFrAmEN0ZIoeG4sYx8LXZzDq6ZKConUldD5KoCbtF
         B1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506096; x=1799110896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=ztXyYJjmlqiNTaaerxLjdqxZxemMJl1aKueyz6hVW8Vs1mgugQ2icJlb1TVRTb4Lml
         E7DI+h9iwrq3Z5d3XoLJ8Vevat2i43ofR3Rt61wOm7XFjSoQyDTx8sYNgylGz2clRZDu
         qbN/+MbQNZ60fgxxJGSNXjRe4WN6bS4WVKQROi+QMR+kwmrhBeM1LxLWjJe8jTiJCKe0
         tRDev6E58G6uSHypDGvfxP1ccyKY2rImhViCGQmLVh81oGMIeSn8Azu2rKf3tt2B2JKe
         jWGfvz+JyfoQ0zG3pETiv4XWh8gIzWPP5+gp6kZHTGSju6nBlwBOskmKHrwuNWIEva9j
         Ju5Q==
X-Forwarded-Encrypted: i=1; AL+hErEwRVQ9P/zmEaehXDD/RvkdccIexlNV8NDX4dZEiAB+xS8jS3w7/XWebkueSUGaAdtAb4hCq8ilSiy7xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJw/HwwVC+31Iv0oEr01IXunH5MmdbHOv2H8TJenizKCEQ92dP
	qrlZkzvfvuCYS/UGE4JfdZuuxPMGYopz6itFEfNePHuc9Jg/nUKV/mn4
X-Gm-Gg: AZFdTZfl1qWPJW6+a+ATfsK3wMuFrOSJwteUP/tYuhqsDolhwYH+fuBFnjfrZmoU5Rg
	Z1fp14vnwCKg96UVLoLrf+mGXz0l6dIY14zwSnXwZcWNWUU99QfEoftUQkzel6QgMwYs8fGi7XK
	49/11RrkoZ5+rI5UYPFwV5C2Fl4LLvgBuhiJPT/DsfWEGaGb2VbEcLKoGqU8IvBbrhb8FEbCABc
	JhFa+A1X5uXTe5ToaUJON68WI6wQZONAUQFg3aIa05TrLrbZCJexOwCrILMp2UjZiJXLzeRpM17
	Trl14VDleDLDODa8srM4rWlLeh3soBEEkTu9ep7iS66gOK8xwEk69tCVW2d6jWCCt+HoM6OtfOP
	erxIzQqzoigPXT4sx34har9+P+TgsnHTUcx+5oX6A74uotX2RswB0eTbijFuMiONHLhsjakrb6R
	xziZXriIbkAUT5bIJV8qhSAV+0ujeb7nmK0xSeVhbyb9oIT+pe/vB0fYqBesf+rqesMmmwSVST5
	wTiqPU8CaC7fKpQl2V0ujx04aVvM/924qjj2tJS7Un/fLbfgb2g/cA7SyfOp1ii0qherXBTo2qh
	X2RkLu+Dm5YzC+OxtH0CiIRx+ib8DpJSMUBkvqlNBHUfzmUXnMz2H7xc3DHapaqK6wlvtnfyYWC
	x/zBcfMmFOtmBBsNSuss9b8hMLoGSuov0UnXYaCDPL8YdFjDLGRCLM232upadoApXcr41lALcbF
	km5nRVBe7WtLlJteSYGyCDzAvH6Lfdfh4hjf5LQXHpwenxQDqwUjLsJcxKuV5saAoMPhz/aOcFv
	3zE
X-Received: by 2002:a05:6820:8949:20b0:71c:5dc6:e36b with SMTP id 006d021491bc7-73ac45c64admr11417380eaf.26.1798506096556;
        Mon, 28 Dec 2026 17:01:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:08 -0700
Subject: [PATCH v6 01/25] clk: tegra: do not stop clock change completion
 notifications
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-1-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
---
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

