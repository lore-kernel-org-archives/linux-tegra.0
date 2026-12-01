Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153035;
	b=oob7TvWkwoRUVcdPdmuLWkwUwFWQj22qQr9noB24nfoKO/gMdBLGctZSeOU3XmdlYgw1
	 uRCVkX98ODVgQo+IhD77xutS7+PYDvlyCd3Ebp98buSYFZIdz/41G+tDFLEHwwNtN9AH9
	 2xQbdpRGKy0i0xlK4jqhk49TZHurBkAydzRoVJ5S1MhS2bnZ6GC5SdTYF7qaMX3eRGBhI
	 YilGmTwJxzOIvOv8/WdUGfRm/wXRJa8W0SznpdKU5ThzQtqHsZ8YPXY9mjtXVh7Pj/G/8
	 RyJcxOXpsr+0f3lEbkx17AD4UjVh00FFWwvnI0EqqtHLhltIn6icNeox3/hNB3Cm92A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153035;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ginRYwmj62vvdWooMjbKmozJmFfqiq4hh0P2XvXudU4=;
	b=yQDEkgW+CwxDT6TXZVnhYSHrs6ZaIDon7CAEIp2sZPnc3TnM0ftoLYuDgKejryxXrYTw
	 qDpHDg53qnkwqb5gzqJRVf/AH2DF+UszWeMOsXFP6IN4JXG9r/bOZ6CeJlTtinav0RVrR
	 eVIomAhr2G25gd+JK9O0kuBRX2rpBrLgWER+041zXMXp7O43o+mgb+QL74qf642Ra1vlc
	 4FNYLNn/1V2G7vA1AoMQ02gs84SiTZW/luvPmF5WBbpJCwda6Fts8FTsgGItLrmYRI/8f
	 /QQTx4NQDjuu/LCPcN77DX8+uBbiQtsAYg3bIiPtgGLSBTs+k2SCa60vWwJWe/0xPNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjiejBzJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6E2606A32C;
	Tue,  1 Dec 2026 19:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjiejBzJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153034;
	b=wourXLP4tmyq0N4c2vFBY/AuHVHvhoqgaBDoeb2YAbzZzE5zSxH/TQhmxQHpevlq9tgi
	 r05/QibZn+urucSwPGXeFQcARtdCQdpCh7AD5MXLhEXl3Zt8pN3KOw8tTaE/KCSdDrchs
	 KLANHunHyayb4m++E+uBeQY4UF5A9tPkcXk62Rhu3IpPoDwOt2GmgiKcwa128R3y2nztz
	 niQ3XZ5ihLifOOMqvhrxcyEc+0OdYSbmP4m3TuCwh5kHX4J9xD6qCVzjAAulNI4wnzdB4
	 2O71K5GQdFpef6fF85gLb3ZCXq5JMRLWB4udhwpPCfGwPMAOJ11DN5kNJJOQrKiL9Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ginRYwmj62vvdWooMjbKmozJmFfqiq4hh0P2XvXudU4=;
	b=1FddxBRUEGo8E3MEjTbanOUCxEYYSfLzzmQysY9cOdJTOHOsp+7BHhCWsPVwtB7JAL4p
	 6jTyD9p8p139xD/xXag5TEkVsoqdQoWfWyDfbfn6DIYZ+EgwpvdbJyCSX1YbfXxB5wUqf
	 speC31o3Jn+ju8qZqAlEaBpcu3pi3++HDAjwZOZivjrixG1BDce4qi0sLZBny4BoY6Fg8
	 9WYx75hRiI4EN4OcFbXgx2bYyNEgNeHpO+g4ilznP80xhral9HVV7Wk1sF7LsQPYZuzlU
	 bGBn0lNfffNppFw7E0XwjG1zvlKo2ewYAVx2NfdTsL0h+UDIoiTwZED5ofQYy4AsfCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75D4B1F000C1;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153034;
	bh=ginRYwmj62vvdWooMjbKmozJmFfqiq4hh0P2XvXudU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mjiejBzJQAQBqS4S2uifzgLdSyCH//fr7Ib1Ou0IHK3mJkNKCVf1BceyoFBTnw69b
	 SWQz1wZKISDzGI5B6YOStwVV6cP6GVdU+YRpL/MVXXoLx6/ch26aaF1VHLoxIz/jQK
	 +f40NWwAvMxji5C9+88eqdL0MKHzPCoFEk6klRXTBSG64GlzxwAIIgT/l9JxxpwN1T
	 O1qBHeikcC1NmPCcTf+bsYWwUflCBxmDVYuhh6ONdxZ2WjP5QBH1bIw4/Pyy1b0sb7
	 wNzG4tU7wXpHpM6EGUbv2dDPbXzTUDQ8z+gpUdSovd3lwHGSPc7qhD0WWcd9crhnDc
	 hkxxu4rkslyIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBD054EFEA;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:36 +0400
Subject: [PATCH 5/6] ASoC: rockchip: rockchip_pdm: Fix unbalanced clk
 disable in remove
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
Message-Id: <20261201-s2p-asoc-misc-v1-5-eda774714731@mbzuai.ac.ae>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1397;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=udQq+DRU6zRewThOy2P14m7ln7Frw3nzQRgVnioaid0=;
 b=xzyUyGpbocKx9zlqaNzBscvWC0NYYL/bB9+YIU9LQt/+G/yTxpREmod0kUO8r2YSKPENcC/Ed
 yt0EthlV20kAKpR8QP+EB4ZJS2WfUwFS5iw2zvP5a3cRHHngONFUe7q
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pdm->clk is enabled only by rockchip_pdm_runtime_resume() and disabled
by rockchip_pdm_runtime_suspend(). rockchip_pdm_remove() disables
runtime PM, calls rockchip_pdm_runtime_suspend() by hand if the device
is not suspended yet, and then calls clk_disable_unprepare(pdm->clk)
once more. The driver holds no enable on that clock at this point, so
every unbind disables and unprepares it one time too many. The clk core
warns that the clock is already disabled and already unprepared, unless
another consumer still has it enabled.

Drop the extra call. The clk_disable_unprepare(pdm->hclk) that follows
stays because it pairs with the clk_prepare_enable() in
rockchip_pdm_probe().

Fixes: fc05a5b22253 ("ASoC: rockchip: add support for pdm controller")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/rockchip/rockchip_pdm.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index a0a89f5bddd9..cc057b47b4d0 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -670,7 +670,6 @@ static void rockchip_pdm_remove(struct platform_device *pdev)
 	if (!pm_runtime_status_suspended(&pdev->dev))
 		rockchip_pdm_runtime_suspend(&pdev->dev);
 
-	clk_disable_unprepare(pdm->clk);
 	clk_disable_unprepare(pdm->hclk);
 }
 

-- 
Git-157)


