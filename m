Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153031;
	b=R5LVyYLMiwFC7Bv1LYGNh08+LTW4USa8Z6t7KQQW07pGH6Z6o41AkDA8tBZHnbCJgdi7
	 i36LgS5DI2IFYYto5va9F8V2hNpPTyqnHHuiaEyLlOrlY4q3jOCCbu5yCpPwsDCem2DYY
	 JC7FITqWeqauRq06a90hb0HQmqg2oD9xHV488N4sBlfGn1iAiqV8bzvvCZTDPEC86gNzz
	 5/5XvDIMjsupX5YQ0WUEVNOgouZtVq81IyeRDJEf3QP23LQBoAm0vrQ+zVpYDK/SVaYyp
	 rVrlV85MzdLpjCqcm0wHwJUZq4dhahSdfDIOGahNp8xOa4C9j2BVG0oVL15AR3JRzoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153031;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SCyKBM+7D2rzBBzQvMa8M/UcIAEQ/MoqJAGSBE3V8lg=;
	b=SVRGRjUQ4Lz5YooWwP1GNA+I7n7wv7aKcBVgV3oQ2FzIL8FEIVx4NOpda3vr/DnI1LtD
	 ee/BdGeXjW6xggYyrptVXsTyyl/dK0LkXZ53DT5FLRdHvD2hTgbx4ji8bywUCVozn5lGW
	 rhTXfLaJyNsfwg0qKWnXLWCag7CQLQam1hhMGP0/1YKMKC97uMHX2RM4NH4+F4SO0ohoc
	 2/re6wvE59ZxplTCH146mxsyr678/VGoXiojKVi53bP/+cCmTuxKeuFwYcOFlUCQEj7Ik
	 RDg4KLehRI6bdEwp+CWvVi9S+HDSgMJqBKV4LbYHSLh12I6JAUbjqabTy1UxtIqpUXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ondMKyWn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1911D606A32F;
	Tue,  1 Dec 2026 19:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ondMKyWn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153030;
	b=kWsGKpORc4LJoDdio35F00IXeBL5NK4v+xgVwA/ivO8uf8zQO/4AvkUGG01l1TudKv1X
	 MWhMyHCvnUD4VgmRIINKGq5z8/I8ItJorTuskSbKJFwP17Ad4l9Xz0fPSyWiW0nBrh/hE
	 HQiAarxVwt1VDqlyXxzv5tIP9c/ebL4oFRkiUMVeeNmy01+EtIX1MVCtao39SgZc3dCTo
	 5lGodFTUuMcsAlmuFogm4BTXECWdV6SUliHf1p/+Zvws4qGSqrh9Zz48DwUUo+pdYf2ws
	 4ZVtsKfjMHmXEeRCzzCfd7wb/w5Fd/g/XsBzh4naUa3REURpMjseg+sQlJt7BjpxP2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153030;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SCyKBM+7D2rzBBzQvMa8M/UcIAEQ/MoqJAGSBE3V8lg=;
	b=KRLnqwDP5+hp8AMxBbnMQdAG76WyDBM7m63VQT09IK1o8qt+WNE126LkLeV8TizJ0q3A
	 bGKJ6wIp+q7w4giyUjUYgFHAfNr8um+kuAKRs/mHJoMwRZhnhqkBHMB/KURl5vBJPGCb8
	 KnXYq9gaIn7EqOZZf9+P6ZBDrWfFizCK1USzjrgfgxvQV0UUel2cVOPYURRuq4PlMFYi7
	 fIvg4j/y4bpXeUggO8aTTieX9NIJpYuZO+EzVtJq+MYFu6YuB9kEBPZ09L+G/2brzbSEz
	 mcyk3eYINKfOgNzlx9XjZGRjTG03ZVYXPYchGTqIgpeDKimPAYNEDRvAdM0NhXNRkqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19C211F008A0;
	Tue,  1 Dec 2026 19:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153030;
	bh=SCyKBM+7D2rzBBzQvMa8M/UcIAEQ/MoqJAGSBE3V8lg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ondMKyWnQgSDUrkQbi998yAhH9b2/4Zm2+r7r+r5R078eflkHxQWzLvQJg9GrN8um
	 APINuqFA/Hj6LYXBa4dFWEsTTK0ITI1ts81lFG2r5HIg3CxYMmqR+7AlqLFnG7c7sj
	 9310pzgpZklAGAF3MmX73eJCUZ9ThAMbC55LwNbwnM+A93LuQDlZmhmenC0kUgFw9Z
	 yV0Qi/ggo+8VYhnLAfeCMbswDrAEJBbkJCfa0rJJDqTlRtpqzeU4kN0jIEvIp1RPtH
	 NHoB1DFzwi05jaioVHQP7Z4vWf13pxE5TdSW98AwAy1Cifa8OpwlNagllkej6ai7rC
	 pDFb3M7r3Nbwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FC774EFE2;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:34 +0400
Subject: [PATCH 3/6] ASoC: wm8903: Free the IRQ when component registration
 fails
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
Message-Id: <20261201-s2p-asoc-misc-v1-3-eda774714731@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1137;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Y8fH/0RzDjcl08iiXX+DpX2qLYdz0FeuDl9HxlDk3Cg=;
 b=4gJz9KD6DFufvVz5KLsO/Pw+8J3efd3W9+EVhMGoHLG0NUobOKUevGUtEDOXrSe4hloAVwvYR
 yd0yGb/B1k4B+KkAd4+8h02Q5tQjPgQQVJobKBzZA2ejACYfvfdK3VJ
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

wm8903_i2c_probe() requests the interrupt with wm8903 as dev_id before
it registers the component. If devm_snd_soc_register_component()
fails, the error path only disables the regulators. The interrupt
stays requested while wm8903, which is devm allocated, is freed.

Free the interrupt on that error path.

Fixes: b7c95d9146c8 ("ASoC: wm8903: Move interrupt request to I2C probe")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/wm8903.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wm8903.c b/sound/soc/codecs/wm8903.c
index d47799209727..9f988e217bbf 100644
--- a/sound/soc/codecs/wm8903.c
+++ b/sound/soc/codecs/wm8903.c
@@ -2195,9 +2195,12 @@ static int wm8903_i2c_probe(struct i2c_client *i2c)
 	ret = devm_snd_soc_register_component(&i2c->dev,
 			&soc_component_dev_wm8903, &wm8903_dai, 1);
 	if (ret != 0)
-		goto err;
+		goto err_irq;
 
 	return 0;
+err_irq:
+	if (i2c->irq)
+		free_irq(i2c->irq, wm8903);
 err:
 	regulator_bulk_disable(ARRAY_SIZE(wm8903->supplies),
 			       wm8903->supplies);

-- 
Git-157)


