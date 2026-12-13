Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190160;
	b=GitldN34iXWC7RsiQ5UqXlRTkXNY+u78UNjh1rJm7GJ/mtv0NTk90jd8vzLFkLDhVwRk
	 k6HXw3SeE3BfibipD4UEzyrjwPwgGkh3+G0PMCEHIZrWeP9VjxmXK17uHGCiI0LHGvFEe
	 zA826ocniMU2GNg2YwerIen1efHX5zfVpi+WVJ09DmGZ4NH3psJA0lN7DZ4wyhbRIbX2h
	 xGS3cPLv05u4hx1AuET1MPsiXnGu2p70mnJXRqsjqm8Lxmpc+wGVF+JVHGv804DPrNLhA
	 M+UzsKCpujUWavp539igQNiP115mSnGNBbYGpnBBpxkDl7k7rpO2MpL6OSZxB4nPp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
	b=4f2ez+xFX442M2v6oQj9n/pnlNa7xCzrKzQ90gHK58fJqFnE6Q/ms0WKA9TQdQ5pyatF
	 KsSej8BJ8HfTl07vw3Du84IcZNyHipm7si7PSYaoS0ZrVt5V0vZUsCLS+ERj/fCbjGGYy
	 0aI9e4TpDEz/C4EM+Le4nwRRz8VHbGRN+sqmobw4SjR7uyh+pge7aO4x9ZGjqW+fPeTb5
	 mH12a8Z83BZXKTthWHqTaqGkqRZIMfysA7YTArP2xqYa4IDYzGoL6Donld7Vuu/x/Y6za
	 Rm5hi/frXjyuWTGyTLw6ufKSqirg9mXjHocjdAwF9qUB3CXCrIC6XGTSv6VKIdQHzLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyEWqWbS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2BA606A32D
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyEWqWbS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22443505e9.2
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190159; x=1797794959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
        b=OyEWqWbSFKRwaKQxJd5fdqVPCbzvOKmJ4+1fmwtBQ9mZwv/XfVbl3g3llJlsqpMZqQ
         3Y1LtrjS1dQyp96IgJClFAWJ4qjsxu6j7ek2A8/5P5dwziSx3edKpTOEOYPX9kooloyK
         FTKHEw/Tu0FcU9/43mRDMnB1SLhxG9LgVbIPTl9LhsRVAECiE43rfENUnlkAg+/jQ1xD
         NqFvRETmGrZpnAaAnvZrALKsfUyZFNFX+jq6MKeiYSm+VT2XcY+nvPXMs5kWcHaP3s75
         NIxuOTXjUTnHOUEpeDWHjBbmKSXa2nrDkxYGINS9VPjHIeXNX+SGZX/fKSheqgkcXT4e
         uFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190159; x=1797794959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyWLdIcm6k+KSxcUcKdIerq5UxCWjgyB4ywjwOHlQ/I=;
        b=WVGsSp3ZB5GN6Gysd5ieCC737FekFHi8PcjlklTikrVAu7CYSpllQAWPz9LyqbA9kW
         bhXeheZl7R/8FJVJXK6w4UvSC45IyNtvPaWaFuwpfH0w5uYAOcyY1JVKHzZDjhS04fkC
         xY5SfIcpv/e9wwkkyWF6MjA9gGsdx03ll3gysyJhCToXFSG3lGNUEeGn05guutdvbp4k
         /+2Bi1l05rkem4vBe1mTIn9esIPt2fStERrbLpBzPub0twg5hH8S07gd3TUGoV8A54kS
         WmW6h7w4Q4KVnwDcqeBS3PMBUnaUWB8AGH+isqAC8DAv7Hk9YHtyce8PT0zHXoZ9hPx3
         w8eA==
X-Forwarded-Encrypted: i=1; AL+hErGzAGGL7VZMrZY44rqo9Uk2uggIau4xqRxkr1Jl2huAQfbdPtN9HC1ihqfmjZDUN9/1I2QRt5bYdDVS2A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8UXaW/p5H9z73njkFWgNZsRqID+T5yPb86l8SaNOb+eUDI/ehu
	xkr47vx/fjA4pK3jMepkuFM4GPWvKY99X6SaU7k939ahDJjjpqSKzTED
X-Gm-Gg: AZFdTZeKLvtM0GInGNn5JqnBYpGSCPLJtnbgmEG7D3ITATn79u8HA47PRHUiH0rs7s5
	LxXgfpPvpLE/4ym5vnDaNWerJejcg44bFBy/EgwF5gsJZP1IxilcIwIzvtOc3yvtbZkTkwoGP3e
	C84Z/Dn37xFlgpTLWh7BodJO/yRwV0j4TtP0pu9xxAxpmm3Xnfm4rbeQko1KPoQ8FDEUV6nR1Cf
	PdWTQ6oMscf68zm8/jeC+QUJpeeP14GIM3IdWMQW7Fhl1jbZs4NuzgRtha0BE/QHFf0v0AXjaJb
	O/Ie1LCkX2QzZWZHsUvHD5prK5kaT7rmvqbJbblVTCBWEe26PPsIWyj/+0meBwnVSIxox1ENLLr
	4DgCOl4FLT2UQfzQdxqNIi9uQwfnmWD/hR7SP0fE2q34yZMmrsY9fKODAWGUNwFYnTJcrD5k3yf
	Pe+XmbsW1qR567w6HBLU0kCgMB/47w+uRHseSgLuBmNyCuifZUhvH2S1QqcOWZOQKZe845wwNnT
	AsoN3A073mypmpcPzJifAEgUwEFAicxkYXtSrqqq8gVNUhBnjhpclMFnmfrkIP4SttiBwVlp7Rm
	YnZZNuTh5GqB1Fr7hsVSIf31zK8PgxMVN4Q5AseUJPZc35R7Tfu/pWZhK3/Jiu+SgRVDAG5TjfF
	XiVsu
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:eda2 with SMTP id 5b1f17b1804b1-4bd8168ef91mr23557955e9.12.1797190158686;
        Sun, 13 Dec 2026 11:29:18 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:18 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 3/6] hte: tegra194: drop timestamps captured before a GPIO line is enabled
Date: Sun, 13 Dec 2026 21:29:07 +0200
Message-ID: <20261213192910.2934104-4-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

Enabling or disabling timestamping of a GPIO line can make the GTE
capture a timestamp although the line did not change. The consumer
can see it as an edge, possibly after the line has been requested again.

Drop these timestamps. From the start of a disable until the line is
enabled again, drop all of its timestamps; after an enable, drop those
captured until just after it has taken effect. When a line is released,
also wait for any running GTE interrupt handler to finish, so that it
cannot deliver a timestamp it accepted before the disable.

Fixes: 09574cca6ad6 ("hte: Add Tegra194 HTE kernel provider")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..d77588851cba 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -17,6 +17,7 @@
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <clocksource/arm_arch_timer.h>
 
 #define HTE_SUSPEND	0
 
@@ -114,6 +115,7 @@ struct tegra_hte_line_mapped {
 struct tegra_hte_line_data {
 	unsigned long flags;
 	void *data;
+	u64 en_tsc;
 };
 
 struct tegra_hte_data {
@@ -609,7 +611,23 @@ static int tegra_hte_en_dis_common(struct hte_chip *chip, u32 line_id, bool en)
 		val = val | (1 << line_bit);
 	else
 		val = val & (~(1 << line_bit));
+	/*
+	 * Writing to the enable register can make the GTE capture a timestamp
+	 * for the line. tegra_hte_read_fifo() drops timestamps <= en_tsc, so
+	 * U64_MAX drops all of them until an enable sets the cutoff below.
+	 */
+	if (gs->line_data)
+		WRITE_ONCE(gs->line_data[line_id].en_tsc, U64_MAX);
 	tegra_hte_writel(gs, reg, val);
+	if (en && gs->line_data) {
+		/*
+		 * Flush the write to the GTE, then take the cutoff from the
+		 * system counter, which the GTE timestamps with.
+		 */
+		tegra_hte_readl(gs, reg);
+		WRITE_ONCE(gs->line_data[line_id].en_tsc,
+			   arch_timer_read_counter());
+	}
 
 	spin_unlock(&gs->sl[slice].s_lock);
 
@@ -687,7 +705,12 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 		gs->line_data[line_id].flags = 0;
 	}
 
-	return tegra_hte_en_dis_common(chip, line_id, false);
+	ret = tegra_hte_en_dis_common(chip, line_id, false);
+	/* wait for a handler that accepted a timestamp before the disable */
+	if (!ret)
+		synchronize_irq(gs->hte_irq);
+
+	return ret;
 }
 
 static int tegra_hte_clk_src_info(struct hte_chip *chip,
@@ -742,10 +765,13 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
+			acv &= ~BIT(bit_index);
+			if (gs->line_data &&
+			    tsc <= READ_ONCE(gs->line_data[line_id].en_tsc))
+				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
-			acv &= ~BIT(bit_index);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
 	}
-- 
2.43.0

