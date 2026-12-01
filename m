Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153029;
	b=uDDt5ykl+MwfbaORb6MQOyztpbImKKk0fvpFDp0zu+EepX1j/FeUcf6N4kgxgHF/ROa3
	 ZvPJFzsK5CL0YPeWkR4wHia0CLLgRkkkQggjH4xrTp8U6egK3Yao2mRFN9aihW6DKH6mf
	 lvBspe61LHEPo8Qp4Ve5ueSarJmPvzIuHSN+0/NpFdllB7TquPD9V2Ye3WPkSpoxtOWUe
	 +iFwDImxwk/BfkWpuu9I+5PKc/T3cFvMIwySdEf+FKbLsS1BlI1G8S5hLg9Yhj2TeCF7Q
	 C+QSHXn1tgsNVlslSx/1XTN4jOaxYpAPodDQXzjEGbT0QsWS/5+joUPzLJQwtT/mqNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153029;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=39FX7h65ZT4Ae0XUZrTm9+VRnGEYFqssx6HRruaaf40=;
	b=UStY07CL0IJiUiMWWUvjqyRbZSj0MBl4IFOBsi1P7DKodkxsodezmzQoYOHL3Q14Pc6W
	 g3D5KUz4REkQMVa+oMltXvXcF48IO6M+syATjY734dGjoTfYmiARFRuOEQId1ob14Tnio
	 vaaa0YLMHLBqsRtkJHX624KBrei/FQf845pIoNDI0EFEVgqZnj78hv14BgSwYql6NKCEd
	 lOKYS4MZJnFM2+1p+iUbusSLdv9GNmboDD6v28Ir/TrE8Z7ZzUjrpTFi20yFtu/ijDFQv
	 /VeQf0ELw9zMLpoZ1IpdaImtKqTn7k7J4Of5k6xU6+5b/MdV5dgbAppqicIPWIMkgrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IViqPG6d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7722606A327;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IViqPG6d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153029;
	b=0qBgujk3AGTapz1YXB550YwZjUT7i0KzhYc8KYLt4rGo928yweMwamTF9uopW2CvtvIw
	 +vz4nhXqCoq7Xrm2il5PXdIyJwt2U/maDJTcxMOt8mGseuY3Lnvuc4eozXMhu3YKW2vus
	 +5dapIkSlCoLblMy2OCgucrwdcdanxzZu/wEhC7LTc5Lj6MNzGY1cvKr/t+tlUQyPWy0h
	 ytO+5vIWxOhW78/9YTrtmW9hPG4Amjrg4GAFLmoFSLc7N30AyKHsROFKCxsrqDvgkoatp
	 eyOoaT9xmtlkJDWHG+CGZ6drJZLLCvrE1Rck1S/4cUOvLk+W6rJCO4UnXGEtIFQcSlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153029;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=39FX7h65ZT4Ae0XUZrTm9+VRnGEYFqssx6HRruaaf40=;
	b=00E4hmve5Mm10fOVphFDUNaoZ9lMLqqKiEg9TvL09RdNOtA2btxrXnxG4y6J8iV7EqmI
	 GaYrfufyRgwGtiihpXlbRzQ5bTlYddna+ZpuVfs/FmL+deXFDpfMrl23uyNHMHhLibLP8
	 YVOnuLnK1LLkEehs0+MOc8lypU1ntT6bSYsrmW07ydzM488PrQeAUEv2THQ7CWQ6XeTN7
	 8YpoXcLbQW/PCu16EZ5U2YkDVSkDsYer+ws+Ens4oI5V2/l3DOMV5nsu1WLi9/tTwDAD6
	 Am+OPlQVxSp515QAXj2MGrckjsZt5Bj41Wt8/VqpsHlbs4CuqTMN8UaDO1rkYShLCfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45DED1F00929;
	Tue,  1 Dec 2026 19:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153029;
	bh=39FX7h65ZT4Ae0XUZrTm9+VRnGEYFqssx6HRruaaf40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IViqPG6dvzpJRGYdh3z+dF7R5trYKWOwCQ2xkPXNg2PVaXHiizUZJucpgdhKqPH5c
	 14lebrhDINNx4edx5Ik6lacdGzSYBINk1bwMsaex6TwcuVjKtQyMpduNxKCds6zcuk
	 Jw1EgCn198OAfIJJghqCPNEXQdNGyfjHm3ReNzHCnV8mL+rrn5VocJgs7gEJOUZp/Q
	 T0o/zHpgjtxcOvI0fDVcykLLkpqKcOM2b3NIiwuPJ/kuoBH4Q4vA/6HEcGE0hKGd/f
	 IhiSLTnyJzjhJDAY8RfxecOGfCyk3nbtWGxak95Fi92mO38iWszqI/xvz2i1Oteb4D
	 R1ZtTNZD1YOXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5A224EFE6;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:35 +0400
Subject: [PATCH 4/6] ASoC: mxs-saif: Use devm helpers to register mclk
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
Message-Id: <20261201-s2p-asoc-misc-v1-4-eda774714731@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=2522;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=cs4qeJ3fLUjPfEm1VNMrbw1MOMyT0L+RFPyDXv2u2GM=;
 b=b78eXggQ/E483ebF+SHfjRZE/lVW7S2av/4S/H1dhbhk/5m7R3lLVoXogueoApLAk9olMg5Ow
 yolIO6zwzU2AoaqBP+sBKGl6xBpumqvsC++bHW/Bm3onVpGYhkD8GUB
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

mxs_saif_mclk_init() registers the "mxs_saif_mclk" divider and an OF
clock provider for it, and nothing unregisters them. The divider uses
saif->base + SAIF_CTRL as its register and saif->base is mapped with
devm_platform_ioremap_resource(). When probe fails later, for example
with -EPROBE_DEFER from the DMA PCM registration, or the driver is
unbound, the clock stays registered and points into a mapping that is
gone.

On the next probe clk_register_divider() returns -EEXIST, which
mxs_saif_mclk_init() treats as success, so the clock keeps the old
register address.

Register the divider with devm_clk_hw_register_divider() and the
provider with devm_of_clk_add_hw_provider(). Both are then removed
before the register mapping when the driver is unbound or probe fails.

Fixes: 7c9e6150f2e7 ("ASoC: mxs: register saif mclk to clock framework")
---
This also covers the error path fixed by Wentao Liang's patch; only one
of the two is needed:
https://lore.kernel.org/all/20261104024048.1508618-1-vulab@iscas.ac.cn/

Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/mxs/mxs-saif.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/mxs/mxs-saif.c b/sound/soc/mxs/mxs-saif.c
index abdead349a4d..d6aaf200c9aa 100644
--- a/sound/soc/mxs/mxs-saif.c
+++ b/sound/soc/mxs/mxs-saif.c
@@ -765,24 +765,23 @@ static irqreturn_t mxs_saif_irq(int irq, void *dev_id)
 static int mxs_saif_mclk_init(struct platform_device *pdev)
 {
 	struct mxs_saif *saif = platform_get_drvdata(pdev);
-	struct device_node *np = pdev->dev.of_node;
-	struct clk *clk;
+	struct clk_hw *hw;
 	int ret;
 
-	clk = clk_register_divider(&pdev->dev, "mxs_saif_mclk",
-				   __clk_get_name(saif->clk), 0,
-				   saif->base + SAIF_CTRL,
-				   BP_SAIF_CTRL_BITCLK_MULT_RATE, 3,
-				   0, NULL);
-	if (IS_ERR(clk)) {
-		ret = PTR_ERR(clk);
+	hw = devm_clk_hw_register_divider(&pdev->dev, "mxs_saif_mclk",
+					  __clk_get_name(saif->clk), 0,
+					  saif->base + SAIF_CTRL,
+					  BP_SAIF_CTRL_BITCLK_MULT_RATE, 3,
+					  0, NULL);
+	if (IS_ERR(hw)) {
+		ret = PTR_ERR(hw);
 		if (ret == -EEXIST)
 			return 0;
 		dev_err(&pdev->dev, "failed to register mclk: %d\n", ret);
-		return PTR_ERR(clk);
+		return PTR_ERR(hw);
 	}
 
-	ret = of_clk_add_provider(np, of_clk_src_simple_get, clk);
+	ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_simple_get, hw);
 	if (ret)
 		return ret;
 

-- 
Git-157)


