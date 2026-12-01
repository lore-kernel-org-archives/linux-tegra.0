Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153040;
	b=ihBRSwUYjkcWAsKpCYTmjaqVovChyIhfk9EIGvTQgisHxgTm9bBquhKx8XjZ5NR9Cvgi
	 JTa+XDgKDeyGgpu70fme2t5rHX9nMUY2eh2Xk1xNifT3o9Y9fW1iyp56Pd/imAegwj1KB
	 ZhdALN5n0otxWDoa7VDB/9m5+NZAYjXgM/GvBNZuGNPPLozWAHGmphCcGbjQINtmM6xW1
	 uASHawMnN6cC/BoolXtoptN6NPsJZ2P+K3QhBH34t2UVC0L1yUFA/lVux/gmQV+zL9q/R
	 p4F8totWUKOAzefQ9Pr1EF9vHBUlB/oU6d/iUCxC+wAy4qFu5eeYXzhpZoRBT7UcAdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153040;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U3kOA7P+/6/w7tsQ3jWuCUIrC3raA6HoVX1ZAJdkLkw=;
	b=Y456zZ0Nst6MxXoqg2DHt55vjs8czArIeVU2V7L8dtra6lJWYDSUDVv/tTDrmc+qrqEj
	 9VYbPePduT+lp8SmfKDE7cmh2t47vplaGmQavtqmnQLsEqmGclf+neMWXDGDFZyicanPq
	 Cj+5ZAvPmFq9+igILOaXFCJyr918igeqm4M9zEs6dcNLU5ybPDA3nZrcbCF8cNjpjvreg
	 +PVQRTlh2JwiLJzJvZuy8dFE9YMG46MHFuGpit9rb7nbJH6hhLpaOqWpk1XbEdBwBaVHX
	 DDSu+gtZjdwE5UhTOI9Z415kZP+b3r8M8sZU6lvcSF0co7VZFobkZXzlojtUktOrzow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mg+6NL/K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDAC606A32C;
	Tue,  1 Dec 2026 19:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mg+6NL/K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153039;
	b=XHZ7cLrZTzUkrlnlxkGHGQk82iXGUrBSGlqfVOecAyUlmvmhfFmWyTqyiP09ND8HOrYV
	 CmwJku0EOw9rCwdycsw22XDYnlP2j/ta1FFodjsvcVaPZBqj3y4VX87ezb8jSEuE2/mpx
	 Z/2h8gi3SizrxCuC1k9xhvTHGPKbfbhb48wpYVITIrbjz7gyZoUV+dVDOyUBqZ3pBSs9k
	 MudrutymuT5YOj2yXNeFDu6YU09jv4pE94cLLDa2GwJJoJ9YDCBr70CG+eNhb+AwV//ru
	 YiWEUoYSCdsqfeN0/2dasOVOlRk2B31OtaW5DiSzM/EWdZamEPD28dsOSEMdilxY1Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153039;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U3kOA7P+/6/w7tsQ3jWuCUIrC3raA6HoVX1ZAJdkLkw=;
	b=3CBuWfS4/quYJbGfqxgN8xIv7reGmC7PIWWNiZrL6XTtw2knQj2HZBfL6S4EE3jmF/c5
	 m/dDC184rvV5QInPIih3TGxt68BqJuxZz5YPxKeTHKR/rOfpAsRSEYOm6oTS0gGB6rSvU
	 HWNFdO3jQMKjEWYRr8w3afo8NgZfbVj2cw6DmOivSiKoKG70NqGuXVM7cChw+bv+JiTp7
	 cUg6jbvQDmScxRRJhjGejtbuWxjZRg81t4CxC4A5sXvb9f4hIoCfqV69BdfE50dCr7q/1
	 wpD0EWKG4K89gfnqEc3iIaW3RX30Jq19BpLaW0ZIX2wK7sBG2uzCx6X9NWYyYPc+GBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78DE31F00893;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153039;
	bh=U3kOA7P+/6/w7tsQ3jWuCUIrC3raA6HoVX1ZAJdkLkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mg+6NL/KlL+320E4Lqwa33+kMitXLLhvOHfkuzsAdIDshxekGorNqKAXZVz11i9mY
	 XMRCBZN5zSbfybNqcvru9+fj+UyPPOvK07YhfsAmZJdegadyyXeVG5VkkYxked64Jy
	 66JVa2ZvwVhGsX7PCRgbQC3hGf9ErcB+smfGH/IeKLjRocSw3dTYLpLfRybobqcPXO
	 +7VGHT8ciXNVulOBw3xkCpWAlG6CqApSf6Dwsk2Sb4x27GGMpFFl12ACZU0xlPopFp
	 gwdBbd3BuzJm9c+DZFq/JndVTxwMhovJFbWBjpeC1xNAKSF7I5/tjWIE9ezfVlfRUx
	 ljcwyveVIGEbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D4104EFEE;
	Tue,  1 Dec 2026 19:23:39 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:37 +0400
Subject: [PATCH 6/6] ASoC: tegra: tegra210_ahub: Depopulate child devices
 on remove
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
Message-Id: <20261201-s2p-asoc-misc-v1-6-eda774714731@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1155;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=iA4YA0pKxbh5rWl/LeH8lKaKzFYryvw/KhPJB3Y8phs=;
 b=S5rWaQZWSr4GkEC4ZS4/TP0npSlGp1mQY2oxY2C2KBTfWrpGqKwEpMLQzEsp48fOZol1PZ19i
 G5hsZcinXXMD50ThZfZR6nLtm1OIBbMAN3qbfw83ggWHlH8w2TKyZLS
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

tegra_ahub_probe() creates the AHUB child devices with
of_platform_populate(), but tegra_ahub_remove() only disables runtime
PM. The children stay registered and bound to their drivers after the
AHUB driver is unbound. They also keep using the AHUB as their parent
while its runtime PM is disabled, and a later probe of the AHUB does
not create them again.

Call of_platform_depopulate() in tegra_ahub_remove() before runtime PM
of the AHUB device is disabled, as tegra30_ahub does.

Fixes: 16e1bcc2caf4 ("ASoC: tegra: Add Tegra210 based AHUB driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/tegra/tegra210_ahub.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/tegra/tegra210_ahub.c b/sound/soc/tegra/tegra210_ahub.c
index 3deaa599f53a..c2fffdf5e0ce 100644
--- a/sound/soc/tegra/tegra210_ahub.c
+++ b/sound/soc/tegra/tegra210_ahub.c
@@ -2654,6 +2654,7 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 
 static void tegra_ahub_remove(struct platform_device *pdev)
 {
+	of_platform_depopulate(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 }
 

-- 
Git-157)


