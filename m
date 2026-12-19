Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681557;
	b=XNOsJEYZf612BQaaWBQANZZZNHhnFm3sRVcCfAMz4Q0qrwmq3IuU2+m7zo2XedXdlVhF
	 rtW7oebzOK0et66q8f8J5xZP7eIRRPwmwISvGpCuzP9Y0RYKXpdQUXk3eK7miziDV5B8E
	 O1e1HIgjV3sN25HUjaD0NB6MxZtOf1wGWwVJs0bjfyjMn76giRhzDtlOTwFjfboQraACQ
	 YgiWdCZV30L041gDZ7xBi605ryBo4oXK7jcFK431rmhf0gOtOLvrxO59fW0RjRdAT9fTB
	 AEREkG8dQ93TD4ThKLFI4JYjN8tRJKXGOqLlMGIEimvpMI7MPxJpk7xTG2m/uZSOn+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kB5MrSs2gsZkYfHdK11Rj/QSmwvlrrwpEB50ozzUJso=;
	b=IVUfuYnN4YwGDlFrLe03ukSDsjB8PQfipkCKECjuqc2gKaNpVoR4iq9j7Yd1juOrgKQR
	 TCIqQWBuhTOX2dWU0hhQjCQ1D9Bc/v955WBtg6Yss2y+VTRiTKsdPqtcs08QUZDyxvoSM
	 3EP6IbZV4OKojhc4+AJQU/jsi1AhZzNfCIJs3BK2XiZjJHJN8YKYoRfAQdqcRxdKnoyIh
	 nsN8VuAQqEAQE/uMxX16SNxCby3EgwsnKaiRXrfa/ZqCQOC3ZDXe5QQBnmP3jwkaGtdzz
	 tjZLDt7TcnJCVuhFgcXONT5n0GbFhBpFBvRWh6DenzjjRzNk9Xf/EPSB1gzNAJLLx5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4mGqJPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2B7606A32F;
	Sat, 19 Dec 2026 11:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4mGqJPm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681557;
	b=Ys/UxvTKjANY3L/NNgNtcliZKPHRAuLthCxvlmFljIOPOq8dDD/HfH0Cr+uW+KSUcYme
	 c+cvYL9pV60bdsrPzaabDY/9gZ4ZGdH0CuMQUltBKYwuP6JmgaO01cxC5W3Mj3I3dLQg4
	 WGkIWta4lBo1kpDLMPBvDoqtwUaqrti6CReDzRngrw+BvcU1THeXzakU0fYba3rtO9ODR
	 06eO6vIvKqv2Dhl1SL+od1NMlabgCqpRlhn2W2js9L9o8neIXoyWWAMCHR9qQLO4yU4OI
	 U3dkAhAMLkbMwwkchT/M0yTPkh1X0W4Auz61CMa5kru8h3R5S0dzcoqxWMPn2BNHeqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kB5MrSs2gsZkYfHdK11Rj/QSmwvlrrwpEB50ozzUJso=;
	b=uW01L7C+LlaBeQDWXONJ+oXhKfD3PCmImijVJ1BPO7xHFBCBI13cFMOzWUVzrZgugjLN
	 zKm8iH61wcqMs+4lHJJ59tChNmD299y/EJYSjseNWA2O6Z/+i38m5gU11qE6chgI2fX77
	 iFVMoq/G+5Pln2MMXpbKEzvRVT8KClW+yOSRQUKUvZyrP0tbaCNSVLMtCmpDIpRYaawcx
	 Hsl11WJsQeD5qpc/z08faT2FXpPQeydy8KwTlpaM30dFVlzvxjPBp3ZkORdzG0hYNm3ml
	 /v/1ywbzpabvcMDmV9Kk7KsJp6Cv+TZfSnR+4KbYmakJfIUSJocttvIZjNLLiZ9fMWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2C601F000D9;
	Sat, 19 Dec 2026 11:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681557;
	bh=kB5MrSs2gsZkYfHdK11Rj/QSmwvlrrwpEB50ozzUJso=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=S4mGqJPmh+lkWALrnUUufkOMPkLJ/zF9y8T80J215R0HA8m/MJeWY2jGfDdGOyLRQ
	 lWetAKLQW3ZZfft9LfrMxfXSpdZJwkrmWuBHjFfaaIxMm+hpVVi4FjFWsLUZ91C5pB
	 xPW5hsjz5x8LbeekF+uS8A8VsI45RRYE65QiEjsWGETTW+fqKsE+FHjqCyT1wFEDr6
	 d5t2NiOozXhl5acQ2LQUr3tbQ24kMpYc52UK5VDSaxB3CcezCGv5+nxfEJgG1CaUwI
	 i+25pjAwhlqCu15O6k0GNi7QXdiBj+mqRPb7Ztn1fC4/MlnBklqifsU3VNRLmKuFW6
	 p6DDidIjaI+9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7FB4A55857;
	Sat, 19 Dec 2026 11:59:16 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 18:59:15 +0700
Subject: [PATCH] clk: tegra114: Parent mipi-cal to pll_p_out3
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
Message-Id: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQoCMQwAwK+UnDfQBKm0XxEPtcY1orWkXRGW/
 buox7nMCl1MpUNyK5i8tOuzQnI0OSjXXGdBPUNywJ4DMUUcMlsm2uFDm2LJd2zZpA4U70OIvKf
 CESYHzeSi7199OP7dl9NNyvh+sG0fm9ftLHwAAAA=
X-Change-ID: 20261219-tegra114-mipi-cal-parent-e00669271c29
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, linux-clk@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681554; l=2264;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=cUbLrS05biTMf8L9KX+G2mppG/rnjGvhWHMR2uiCgQg=;
 b=rLeHf6i9N1Gxprmj9NUdoaV8T7yb7sUvJHSbQY/wuZ0b5EsDn3aRC2MtqGNDFg+zYy+52hHHV
 +js74+0rRRKC63t7cxgw63/mJWTPBejp4ufEQHUZJGnuDbA5bnr6zmy
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The MIPI calibration logic on Tegra114 runs from PLL_P_OUT3. The
downstream kernel enables it as "mipi-cal-fixed" next to the mipi-cal
gate. Mainline has the gate under clk_m, so nothing turns PLL_P_OUT3 on
and the DSI calibration times out unless the bootloader left it running:

  tegra-dsi 54300000.dsi: MIPI calibration failed: -110

Parent the gate to pll_p_out3, the way Tegra124 has it under clk72mhz.
Drop CLK_SET_RATE_PARENT with it, the gate has no business changing the
rate of a PLL output that other clocks share.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Seen on the NVIDIA SHIELD Portable (roth), where the bootloader leaves
PLL_P_OUT3 off. With this change the calibration passes at boot and on
every panel power up, and PLL_P_OUT3 is on only while it runs.

This uncovers a clock enable leak in the MIPI calibration driver that
keeps PLL_P_OUT3 on after the first panel power down. The fix is at

  https://lore.kernel.org/r/20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com

and has no dependency on this patch.

Tested on top of v7.4-rc7, build tested on linux-next.

I wrote the change. The Claude AI assistant found the second clock by
comparing with the downstream kernel, drafted this commit message and ran
the builds and the tests on the device.
---
 drivers/clk/tegra/clk-tegra114.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index 392eacf91e35..53899f2b1772 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -1061,8 +1061,8 @@ static __init void tegra114_periph_clk_init(void __iomem *clk_base,
 				    &emc_lock);
 	clks[TEGRA114_CLK_MC] = clk;
 
-	clk = tegra_clk_register_periph_gate("mipi-cal", "clk_m", 0, clk_base,
-					     CLK_SET_RATE_PARENT, 56,
+	clk = tegra_clk_register_periph_gate("mipi-cal", "pll_p_out3", 0,
+					     clk_base, 0, 56,
 					     periph_clk_enb_refcnt);
 	clks[TEGRA114_CLK_MIPI_CAL] = clk;
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-tegra114-mipi-cal-parent-e00669271c29

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


