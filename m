Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176660;
	b=sfbHnbYqb+NZHD+QdoRF+fRuwTSXha0hI2fZUYH21NxPuNwQfpYRK74yXC3rHBKLelnV
	 UikCyJqdmkrcR7yWx+M5X7nhplBF3o2P4tMPSN9IWNszzFe03NhLFAXpIbM+qrqYGjnpF
	 HK9u2/SwyrLXX8/RsYSCj/RUPszSLU7NT+EhOhMh7tSdz29UtSk7LFdIpmDZYSLTF/IEs
	 PkxF1iFCK3Ms22pnLEf4u3SK2f/44Hd/d3XyDXZ+LRM7Eik3f+yjfAF4h8btahz2x2SeU
	 yM4nfjLlKO4O4VbdkoVlys8fY+s74FHzkbog3BOwAoa1X0dCxG7Sz0WxWkAFr99RTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
	b=Ka/+gTDkklGkoGInN/F3gmRza/O+dqKClQgiyHkwRUwPvhJrsHTipCzz5UQj9tPyPa9Q
	 NOqDt4+BTPSd3QAZ3W5y1KWFf2HvQ9qJRnBq879wNKRKmXCDu+u7CjotDEKga+lVWGown
	 ke3BqMRD3BZ4mJVbOFjBPAqK26CMRWtvyTHuRGH79UQ7w4KzdGH9im296eTfZ3HUWykyP
	 GX4Jyrt+seddBQNTclz5WIFqjjfcN2XqdVmadwKEpQHbGS3HlHHS9sEJtBFP0KiOtX95+
	 7LCjrapCRXrHeeu2qTAmctpCqjsOHCJC5q4u2dcjzCozFJoOvPS7m9V0cMUuDPTCIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZonloqkB;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B7A606A31D
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 15:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZonloqkB
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1540033b3a.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 07:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176660; x=1797781460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
        b=ZonloqkBu4sBa2QS9HqWNOAkKJgnK0npDR99QtFzsUT8nDGu+xTsiYsJbDeiePOoyC
         4tchf97o+VHa7mOntAfEXqGg0pDBgOyrIgfcUi4bSBPuVn3cXu6Fzpyt2W3UlnyEvg5g
         9PTiuBcYT8oLCqKNoWj/JdmdHett9NIUYdYT+WE1bKKLKblr7HDZkKALKzAYbtDbpgHZ
         E7NANOJfppfEMpEoWp1ewBtctfO7unvRXqW5J3496veKZYui3nsvjSeQWMR6hTZC3f8Q
         76XUKtbCVbllj6EIFrgzJUEgDulTWT2LzVWuhm3n5aIgHZ+HbKIPiALkT6A9UYL93c8K
         409A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176660; x=1797781460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
        b=q5t2AfJmF1cLfgRHlqhjl+YT+wFu5vVxQ7v3MTfAWrrxbuYT/sK1NE/YQFUNcg0yyq
         iRQDe/Xdbj6/Q9LH9b2z16kKJ1W3WK7yWbIA8qloNZmglewM/NpxjXshErn8M5F6ERnD
         51yECFY8ySEuOSI7ir+UR2cxA9ravMlHMg/wXRDfTsnOvEEZA63KLBJJWt+IXZohxV2b
         VvgSA6NtyU8wIExedvmiBsEoxB3nZ6lzushjCamjz67swpF7YoPebKQZpriiNtf18jI3
         076F2UVHpMVFXzzU7cfugI1wPorCpETA1iPzzB1R86RckX/PV13AFUU45OXgW1x1YqGZ
         yjug==
X-Forwarded-Encrypted: i=1; AL+hErF4QzWDCaxLq5Ag1fI0SmSxhjubmVkxJw88QOC4FGoFrk7KxljknmW26YjOgWmHtLWGiqWykPfbiNdkaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZUMsz0r1MwYB/0Tky8vLt6t2j3L857W0f8ExOmyjKCugJ2O+u
	NwwxYWJIJrWY0lS7R4KIQnQIGkrGpktT1GZvo739YTvLxVHh7qZ92+QS
X-Gm-Gg: AZFdTZf7Ji/87vMwiQ/9ONaJ/A4D7ZptsRMZMAL0p3LG6K3JUsbeIUw0XIh89EbPedw
	jEm5UeoFWE09wRZHR/47/knQt9WQw3qk/cqsdNamWiJANzBMN3vOZEU4noQk3Mj8CsCplJeYIuR
	rWw6CExrxqtlL43zDNTDC3mD9V0AnDo8rl50eWGlVEfeLGaa5p3ecYSMBEd30vO8x+H/CZ1w0R5
	MdyydxV5eOd2Z8u+5WQDXxobKjxdlbCbqHDmg/VhPwUGVKY/azOeEiGH3FC/z8rUKAh+E4YLWyA
	24+PqkgqHFEWvssvxCsSUkdUQwXXEf1jnBOmrih9lSK8+ZwgS2vIBPkcQdLfXY6/XogZixNDbnS
	e+GSBQh1UGBZyzLjyvQG9jJfvg1OvBCPd8EWUBrrPVcMa5kIEt5slCzHNYRTE++snm6gQTLx8Pj
	S+8l7ES2OnLtrDKK9t6RUN4SI1RiYfKPtjvoP0iFU7vdpirROUxYz12Ap5oni8P4Et0bg3CKC4J
	ZHeslobOigL0omwjRC5m9qOgMr5G2vt2E1cuqc5HkuC+PRPNPIOGvZtr74B4MbE1Nhidn47GB6d
	mVN64WTlzYD7A7K2I8KXUPt9c/Um7fk6bsTIKQXVdrA7AZcZn1xwPx6dVvdaaEMCyjBcEJBj6bg
	x+0rwS46XX2XFiH386qzA3lMgPU0SBbJdBV+fXglTvIn9MQhpfazt8vDDjIfk4a5AwfHqzMmL9G
	2KXiSZCfgyDrrMqkTCOvZKsG9pAOiCPAs9maqHnCmbk+mCqH/1RpbIyMfK4gmuNbsMVbVKSBvas
	DpnUpx0Y+DFGHhp
X-Received: by 2002:a05:6a00:23c5:b0:8e1:4716:9386 with SMTP id d2e1a72fcca58-8e9eaea3b0bmr2674530b3a.33.1797176659671;
        Sun, 13 Dec 2026 07:44:19 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:19 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 2/2] clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
Date: Sun, 13 Dec 2026 07:44:14 -0800
Message-ID: <20261213154414.98684-3-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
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

PLL_A takes its reference from pll_p_out1, and every pll_a_freq_table
entry the init table can hit expects a 9.6 MHz input. The Tegra114 clock
driver never programs pll_p_out1, relying on the bootloader to leave it
enabled at 9.6 MHz.

Non-NVIDIA firmware does not guarantee that. The UEFI firmware on the
Microsoft Surface 2 leaves pll_p_out1 disabled or at another rate, so
PLL_A has no usable reference, fails to lock, and the sound card never
probes.

Program and enable pll_p_out1 at 9.6 MHz in init_table ahead of PLL_A so
audio does not depend on bootloader state, matching how Tegra20
initializes pll_p_out1.

Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks and the WM8962
sound card probes.

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
---
 drivers/clk/tegra/clk-tegra114.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index 01c31f62bda16..f89da295ed4b8 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -1132,6 +1132,7 @@ static struct tegra_clk_init_table init_table[] __initdata = {
 	{ TEGRA114_CLK_UARTB, TEGRA114_CLK_PLL_P, 408000000, 0 },
 	{ TEGRA114_CLK_UARTC, TEGRA114_CLK_PLL_P, 408000000, 0 },
 	{ TEGRA114_CLK_UARTD, TEGRA114_CLK_PLL_P, 408000000, 0 },
+	{ TEGRA114_CLK_PLL_P_OUT1, TEGRA114_CLK_CLK_MAX, 9600000, 1 },
 	{ TEGRA114_CLK_PLL_A, TEGRA114_CLK_CLK_MAX, 564480000, 0 },
 	{ TEGRA114_CLK_PLL_A_OUT0, TEGRA114_CLK_CLK_MAX, 11289600, 0 },
 	{ TEGRA114_CLK_I2S0, TEGRA114_CLK_PLL_A_OUT0, 11289600, 0 },
-- 
2.50.1 (Apple Git-155)

