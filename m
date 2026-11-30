Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048685;
	b=s4kH4NutXPnQaKUDsjHn+QUkruaqZKPZeyEjSSQKPmnmzPyFG3r0Hp12MlR0ocyFBQkC
	 ytyNSMjiubYWdbOB8dio76rvtflIHVZWmkJgzMXuYO0x/FAzGh4okReHdmb/0WLvQ7oZS
	 oVEDW0P+qGOwazUZdgasJFj4YGbs2c2se5xwcUyA/DVRUu4aKfW6lHFA1JqKmoynOwf8r
	 OxB+3svv28p/3ePD/BLEHdNoOve30W3PlWJ6sI9S0cQLkOIv4jgNxwOqWaqUGIVJfdoP0
	 p9U4znW8gq2NbIDokSi2c4ExIbYKzWQbkCYgF8tq4xXoMSvVjoNQKP9IPPF1rv4YkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
	b=DJB13aMvIjtjCEwHvLmhIqxqJKG0K6ipON8Dx7LBr0Kfx0G2XKoRJxVsX9+Pze73kUy9
	 r6Y7NS+rdeZTY17zdG3u1EYwEhgFyH2GxJWhmP4uJh3t1dv0e+Ddiz3ROKh9kRPEyK5+W
	 3VBPJOCbMB4s1+8OPOv0bFw6n3btiTU4kbFiR32bEImw9lncJQx3uF1/GSqoxJ4jCs88+
	 9fVB59PxxtwPGmZzjK7nHjNR1kUxK522dcFEAIQCbEytNbRFpHH/vLPoD/rtTlz2f+c8R
	 yiCFLVR+CEl3R5n77w/2UwH+vHSkYIsQ2T0YzRHhnbG5daw+dXZ7BI8z7KWbcEelfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1AD606A32C
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1AD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8914943f8f.0
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 06:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048683; x=1796653483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=My91wg4kbMdBjn2sVl3gPHijmuXZP1aQKJgbmS6pyPJp6UlDmOLsOHGnes5IjTzTUl
         GXpgvvgzNVjlddz8RGBWUGiHrWLA/h7izLjHNURP5ygyRflrCIHS+moJ6J0o1vmpnzoD
         5JuoZmFlwgWb4ndNQwY9VJ7Q+o0sabWsqJFNj6ypc0g/1AKoC0b2h+nGuLJT8qBQXvT4
         boo6fZGwLPVy7l3gRKVE00U99t0pbw3OUpJUcHwbfAw7dYVkQQq9bKqDm4BCXTLRTLZF
         f6Z1LJ6h0tFomQAZ8DBkBI8rKC7nORrEAjTJDbVBn+qjnTmuHbUb87tb82JOa2sBgRRI
         M9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048683; x=1796653483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=LaNu8XZoAhBarW4tkeTgQNghsxwjzyFFaxnRfvO9BGR3lRufXTP47v7slVOyYfd2RZ
         9F1V4Qc5hM7nagU0Mktuc1Ol58lIpTARBTugSdes1Qq59BwS6b+RF6/qrEQMqbaMb8br
         34mexMpLnVtus5eaM6TznU0CnX4PCFjXYZeXY7LbI8lLVafHXK8PDMAcQdjwElsFUDTa
         8JrKOrXfJmvOiiL83lIHe6w/GvUruWnzeiuw5Il5uDriFHFw73TgYMYSFIVEziFHhJ57
         B5Oz/VC+ubfBRQPKGoFPVCZtcPwgklJGWmMkeEYWHrp/WHkyz60lkXTJ3Wh9G3fk9A/M
         s/bw==
X-Forwarded-Encrypted: i=1; AL+hErGfD4vjyG+/sSKLOHwloZxmJED8fZsb+i7ixXBbKBEbU1CGOp53Gnb9XlpEyht0uSkPfjBGV+cAcDEeag==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bg3EEz4mm6ByZiDfB1uJYiwiJQnHNbn2s6cDuPfvcyEeANJiz
	oIzE1i2RuwZhxX41o5QHXVqWDkEteCAG1KXVMGwVqPfTMD0se3p8+XAW
X-Gm-Gg: AZFdTZd0vC5xu06CqkinYHh6B6taLitAXVCe0K3zLFu7Mi9Pk2iPRnIkptGQFvoR4RX
	ZZ0+OjXpt1ZcK80khf84KcsFyYb3k2gFQev/jZUga4m7Mzfy3NeVQYtL+I8NX1RDcw2FPkdSajI
	H6uIYOCwRcc6ukchgencOy66I7zk+7rG9pipoiTXDlbz/E5Q7jy+n3Kx2jk9CUFKyWO0Gf4vRmO
	CoOY+UFAygF4km1YvJfJyDZ8So7jXHdGOGbQsD8/qOgmQCPZF7hDoD8WlNs5CDVD3hB/HnkeSgA
	Aa9kZOX096/hzmflTtYCLdy/Xr0C3G5D0InLJwOFQu37IFbedpt6prfT/BpW1FBTk7TFqsGkMOf
	Tp09Z8EtN48UvLp4MjIMapQ5espZrwG8qB4fTg2B7dBxp87hC//k+FOfU0jkbb9fpHUwc9TFP3L
	/gygis8tK0VRTIIMOewhTKQqlPucLpVnMDXoLIVMV2D5YupWB6AfGOyJNRJtiS0+RCLhw1shZc7
	yKewMSPVmy7L7bpRdwRStX2CQRIYU0Z8y+EmEj2/pj+0Zmk+kv9t/6g2WaLvwORvto0/gUsqkK0
	IZC9FsYpRFsCQvE6JC52abLPV9HH9yAIdh3ldqkbWQ==
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4abb18cbe2cmr65427289f8f.27.1796048683381;
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 2/3] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Mon, 30 Nov 2026 16:24:34 +0200
Message-ID: <20261130142435.1292201-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The GTE timestamps with the arch counter, which also backs the
arm_arch_timer clocksource. Take one ktime_get_snapshot_id() per FIFO
entry and subtract the time since the captured edge to fill in
realtime_ns. A single snapshot gives the counter value and
CLOCK_REALTIME from the same read, so no gap between two reads biases
the result.

Leave realtime_ns 0 when the snapshot is invalid or the arch timer is
not the clocksource, as its cycles are then in other units.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..72ae7bbbb295 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/hte.h>
+#include <linux/timekeeping.h>
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
@@ -722,6 +723,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -739,10 +741,18 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		pv = tegra_hte_readl(gs, HTE_TEPCV);
 		cv = tegra_hte_readl(gs, HTE_TECCV);
 		acv = pv ^ cv;
+
+		el.tsc = tsc << tsc_ns_shift;
+		ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
+		if (snap.valid && snap.cs_id == CSID_ARM_ARCH_COUNTER)
+			el.realtime_ns = ktime_to_ns(snap.systime) -
+				(((u64)snap.cycles << tsc_ns_shift) - el.tsc);
+		else
+			el.realtime_ns = 0;
+
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
-			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 			acv &= ~BIT(bit_index);
-- 
2.43.0

