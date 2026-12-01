Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153029;
	b=rBUGZDrzmf2XKpFIRT8v1Jh9735FC8pSBhMgmaIcg1GnSwSyXAxH4bxyy7mx0ErRtnp7
	 HLfE1Lfa0iVWRhKvaoffLebZXzv16c5XjvvQqnT5QyI9mldeUobingqJc8Tynu0ZOH4EL
	 eBiVKBEs8Hc2gi4ifFeUsiqTPmn4HKC9GQ/xtwxy2TrgVPEtGmmDZu2PEMwvDddYt9Uwd
	 SuxgoO0hEFMrL54dCwtVobfdxZZhMDPkkNDBLuPh0BdlFRH3Rcgl0JOw5YSPdEXLcnowF
	 rVlK7OMKv2iWbUGyc5nhyjXDuWRKhV+wvIh3Q9Z8luOTem386w/wseHp1NYg3HEE50Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153029;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DbChb1Q5fzW1rI0XeSHfWQ1fhkFfqzLsKy8726xQg7U=;
	b=Slzs6MFKxarnr8M3iHZh48Ed6xt8+i8AfidvLIF+cH1wlcgKgj2BXxNG50F4vpLpnnVp
	 AcMVcrZqBtuuZXNcpjS5d4eWHHaQtWxh8zqSfMSPVenBS+/IG3WEU+xY5DB8Q02txlh0e
	 Thr842T3Z2KaEf08Zwfyi5UfMzBDJOQKWqMzyo92sIi97LVL0d1Gl1OXrBXCcGFnchGwH
	 9VHqEBPdfGNeUWMeAJQLmEw9nxB70S8L0jUzRSm1EusGMP2S8T8B9l8b1Or81rU6oRf8A
	 2UtvPBknx4YYHnxbJGzsnCCFuL+ZicF/MHqILScSonweFmaP852rBNQzUwBKO3E7cxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ic9sAlrz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D0F606A31A;
	Tue,  1 Dec 2026 19:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ic9sAlrz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153028;
	b=XekRitLKbY0FJV0p+xRCoAK6owqXsGynwRyPwfuciyADnn+QWwqmVjgMueSdIn2jL5Jj
	 hq19Xc8nW9Xq7ZFuoASXgp3yBF8ZCAPCHaKgNQyQVgmIppPlsNnnE5LAY4DSXC4D03dYD
	 Oq7lqsCxyHdGsdgd0c1B4sPFLbRN4MAUJyioriMZ8lFSBI2hHP0RppI2RGO/PGltSoem/
	 LXH0xyTspRKYNKm+0UHYhBdug/3dTEvgihWa2eq81Zyfp2xehwMJx+YKgHDcRMLPfBXg7
	 EA34HIQSXJCFHg1tMfCvKluOxewfPxWQJnHJnQm+C91lWSQVheslxzJ9Qdx6MbA/IYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DbChb1Q5fzW1rI0XeSHfWQ1fhkFfqzLsKy8726xQg7U=;
	b=n1W7HVXaO9SgYm6PI7KD097E63XuUQYvhok2TNHM5vSFornRjqUuC+orcqZqbggTnhQU
	 E5pCMxwy0Yb+hLsvV280devX+iNbgj0PWAGJwdYCNnRGOAPkJ7F4B9Qk6MSwC+E3b+Z6l
	 fs5Q2IQSZIwm94FJJi6YMcT7UL/H5Nfad9+25/xARTe0sKyWBf5QsScAAFeRAz7hFIQZq
	 y6R2F1ZiAvMd4zDthi/zZEYO7DbRQ8VisEnMYH558Z5CBLJHlzAuv2K3Pad2NrycvOLAh
	 iQJL2FfI3Vbb1ZXB0Kjr18jjGXh/aaSbmOmvxx1AcjIn8LoGRIhrt3p9WQ2XNYFbOZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E84DD1F00924;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153028;
	bh=DbChb1Q5fzW1rI0XeSHfWQ1fhkFfqzLsKy8726xQg7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ic9sAlrz/tJ6+lWmouUbKYj4Z/K3zSo0hwQpBfRPJFtE3RnIGg7heSIDHQ6WFqSer
	 zzW/mXX2uQcePdql/v+AUxRiWI2Pvf1E83lEIqB0e6KmbNsF2Zbjhr9fMysyopTUN9
	 5kt42DglbsDNjWVwbESXaCETju9MhhnN0LrVZCjM6HOiSqYNmu1nBGXfERnxRcfDtX
	 GpHbmBTjoG9Hk6oiQcf75UhNnbRume2LIgV9wJ6KISNYcGKEt17y1XrYr1EF1+EPdH
	 UsaWnL98FJOkJGaCEDo3yNNu5igAlnulHGwwLoHxYs6KoDnHTZpq54tNwE1KK+sLPO
	 JYYCpLr3ZWeug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 794244EFDE;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:33 +0400
Subject: [PATCH 2/6] ASoC: wm8903: Use devm_gpiochip_add_data() to add the
 GPIO chip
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
Message-Id: <20261201-s2p-asoc-misc-v1-2-eda774714731@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=2051;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=pw6+rM+4Yl9PHXZdHAYqC0ueuexL6mDYqQNgpllMBP8=;
 b=k6M2pzTHhnSPgbV5PCRlZjcHOXtWe/SEIetpJd9E3vq5L85VvkWKChpcSI/Sk33OHUlh/ByWR
 Bml0+f/QPGHAhpWVhFbto7y9qly3SiZZ58mcCOlf9Y6lTRTXWJVtgCW
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

wm8903_i2c_probe() adds the GPIO chip and can still fail after that,
when the interrupt cannot be requested or the component cannot be
registered. The error path only disables the regulators, so the chip
stays registered while devres frees the wm8903_priv structure that
contains it.

wm8903_init_gpio() also only logs a failure of gpiochip_add_data(), and
wm8903_i2c_remove() calls gpiochip_remove() regardless.

Add the chip with devm_gpiochip_add_data(). It is then removed on probe
failure and on unbind, before the regmap and the driver data are
released, and only if it was added.

Fixes: 0bf79ef2c303 ("ASoC: wm8903: init GPIOs during I2C probe not codec probe")
Fixes: 7cfe56172ac1 ("ASoC: wm8903: Expose GPIOs through gpiolib")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/wm8903.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/sound/soc/codecs/wm8903.c b/sound/soc/codecs/wm8903.c
index 065499f33d21..d47799209727 100644
--- a/sound/soc/codecs/wm8903.c
+++ b/sound/soc/codecs/wm8903.c
@@ -1891,23 +1891,14 @@ static void wm8903_init_gpio(struct wm8903_priv *wm8903)
 	else
 		wm8903->gpio_chip.base = -1;
 
-	ret = gpiochip_add_data(&wm8903->gpio_chip, wm8903);
+	ret = devm_gpiochip_add_data(wm8903->dev, &wm8903->gpio_chip, wm8903);
 	if (ret != 0)
 		dev_err(wm8903->dev, "Failed to add GPIOs: %d\n", ret);
 }
-
-static void wm8903_free_gpio(struct wm8903_priv *wm8903)
-{
-	gpiochip_remove(&wm8903->gpio_chip);
-}
 #else
 static void wm8903_init_gpio(struct wm8903_priv *wm8903)
 {
 }
-
-static void wm8903_free_gpio(struct wm8903_priv *wm8903)
-{
-}
 #endif
 
 static const struct snd_soc_component_driver soc_component_dev_wm8903 = {
@@ -2221,7 +2212,6 @@ static void wm8903_i2c_remove(struct i2c_client *client)
 			       wm8903->supplies);
 	if (client->irq)
 		free_irq(client->irq, wm8903);
-	wm8903_free_gpio(wm8903);
 }
 
 static const struct of_device_id wm8903_of_match[] = {

-- 
Git-157)


