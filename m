Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172528;
	b=vxNWpb7JtiIqwNq4bpfgUn4p8KnzRdkPBOzxQdGCj/uOtKx2dTq6ZNja+7/euwlRoaNy
	 IzZFJw+5VGSQn5FsSq7is2/fMsiXsC2AMNMODVPJ/5JHq90CGFyK5djKKZ3HCzQlXaj2G
	 G50dFqqT55wsZpfjnIo1LWprzj7uehoeYMTM/z7qNaK5nqSD7+ZJa3eDVpdU2pPvbLFHH
	 S4Ftw8qhLevFtyoibe1slGvOIICKq3h5ynuUo+YzZogheFyo0sqGIozSNj3T1PFMRuVD0
	 qksA0CBxDB4zDHVaB47Dzx+uuzDRn4mKgBE3mRpKSJaJTGeNLiGOETO6GPlUNiYnfww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172528;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZqkV9Xt0g0joJcw/B3aVGWZdG9HfV7ssR1p6MGwyqk=;
	b=O1tV6nhLh/3uJwWJr25+Ulf4hczmUUvjdeYFEtYZPKOSL5AxVqL1g3fpHuTiuSB+Vipr
	 RqDf10dZeZ/XBbIoTciyQQfSMBp+f6NpjK4Rkti2kPzCPx//e9TX4JmfFMKDZQkB+oKjx
	 xQ5AZ2FzSsthG21RCy0f8QT3MwPsgJZRtGU+ym+UOL5R9rYPV/+4xs4u4cWspuxob5qWi
	 nGiQ9yBJ614opuzJoNORaHQ18yDFeNHS+g6uXnJhV1Kstbw6M+dDi1ZQnwUmCNd//XnnW
	 bgWJJjQFywl+HgnBM1UsZ2pIOUSQHuVNBGhzr2IkzwLUXHwvB2421DuCDKfNYy49awg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwxMqye6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D6C606A31F;
	Fri, 25 Dec 2026 04:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwxMqye6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172528;
	b=oDO7613NybvUdX2GWfb0tDb4iMYeLXa6vAFMZi2+AfvchEj0U9sCzZ5H5grtxdkVY6jt
	 meB4DbZbRxqHaQ5zfGjiZBrzneYxnZ8gzDnKN8yS+qJXymkzrw14kWh7ByUDlXygY9MvJ
	 NZvbVwMXA/60jLCFzMQXqF0kUr3qEII4QYH5FMFQF72QgDc3daQ8FLBd5sDyLj/uvabC2
	 YnEdc/ui85Dv300AxFtBjaDCE+HF3BLNyWVXB69l8VXO9nMbW4PpDcpMVBCB/xkrGuHpa
	 c4W2tq7nZAg6e+3PYSFaJ+rh8/21ArcieNKPMbOPkQaC2r4gpplMHAq4ppI7tSPLbsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172528;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZqkV9Xt0g0joJcw/B3aVGWZdG9HfV7ssR1p6MGwyqk=;
	b=AlnNNKlITqmTvp38BKVc6nwg9MsZWqEFT1seXUPdGuJu2uJ3EHRfMoGymUZOUdpYIZH/
	 Cn9Ag29ZtCEuus0sW2EtKg2XL1NzedrhFZGxukGIU0qyf2lDIZ7Ye5Eqox5ITkM2NzqdP
	 iV5/1CJrTok71GkK1MINU/i0PCupvkJ3+CgZ5FdnmZk3H8E3UgP0ljaoAhKH5aqKFNsCq
	 OZ86N+zvNbt5m9GNeSxUD6uLcfIf2eH88LYE7DQ4qCzxyrnMpLNWCpXPKVohXsknL0Mt6
	 ns82y6rs2xiq5WZlN0VPNzqoO8ooPn9bRNfhLk5fCcHEyngFKR1ylR8zH7amDnq7S/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B2011F008B0;
	Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172527;
	bh=lZqkV9Xt0g0joJcw/B3aVGWZdG9HfV7ssR1p6MGwyqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IwxMqye6P+Yp9g80DsiTqQnHAGD05+jZNPTmGmUNLSjFvXeSm0lbIZBAK4aoW8a0U
	 nViB0mw38e/3EcGPkapaITstG0EyhrsHYmSurtGjgp/OEX7GocYKmfyl641187QMRG
	 dsuGjiph6322+vnjvhgZ6vlD28sC6JLY/B3U9a8/X+R7ysLhoHcAadE9uahOL9OzyF
	 EdVtf2PaOBYKW1SX4+3mpdHy9oEMVx9zI5IKJQ5Iz2B5yebnVJ8oN0kVsizbketxJr
	 viMMNg4/kt9bNFCvxf4eDYF7o9kU63PsDyJ4OEBG5Vp0PyXf7bW3wV7tEz6ZmlqJ1f
	 IXNwKtU15trKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3F7A577F3;
	Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:41 +0200
Subject: [PATCH v3 04/16] drm/logicvc: set the panel orientation on the
 connector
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
Message-Id: <20261225-drm-panel-orientation-v3-4-48775405e7c5@oss.qualcomm.com>
References: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
In-Reply-To: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, 
 Jagan Teki <jagan@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1327;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0x0eA9LRTWmOF0gtBxuYDabT26RFlDL5CMWYl3wKDT8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9fmvEgDvAwsN0gys+d6dhQBNQ8qhuZhbbEK
 arfKU0jJKyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vXwAKCRCLPIo+Aiko
 1WBVB/4snUteWwlIwzAfsUtHe3ezptVV9DHnOtUIRpOJpLCQAeLKLotsxI7JyB9zi5znmWe0rxA
 kLQtV9cU3hp5J2DRKhp1w/DzLk0NZ6BYTPi8fc88nWPW8dF4/pAtxCOL99EhMIqjuvyBJBjcMnW
 X1w2E+1/DT+kozR360QgmQ+J3s6uIuHzusyGFZyykfdkTJAP+lBmIWgn4KqIRU0JtFOPVmpvgwC
 /n6PLSsH52W8mmQJwMOvp6yNzw+TX4Lu9MuoiGdus1dOQHfDTTNlmje4/V7cTiGEqR6F82ABqsL
 9Hcpnqaa+oWCUQAejSPXXl1NCJ7RKMAb04F/kydj6QkBV0yg
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The panel is used directly, without the panel bridge, so nothing sets
its orientation on the connector apart from the workaround in the
get_modes() of some panel drivers, which runs too late.

The existing error paths after drm_connector_init() leave the connector
on the list as well; that is a separate fix.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/logicvc/logicvc_interface.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/logicvc/logicvc_interface.c b/drivers/gpu/drm/logicvc/logicvc_interface.c
index e3cd09155721..da1eff4043a5 100644
--- a/drivers/gpu/drm/logicvc/logicvc_interface.c
+++ b/drivers/gpu/drm/logicvc/logicvc_interface.c
@@ -194,6 +194,14 @@ int logicvc_interface_init(struct logicvc_drm *logicvc)
 		drm_connector_helper_add(&interface->drm_connector,
 					 &logicvc_connector_helper_funcs);
 
+		ret = drm_connector_set_orientation_from_panel(&interface->drm_connector,
+							       interface->drm_panel);
+		if (ret) {
+			drm_err(drm_dev, "Failed to set panel orientation\n");
+			drm_connector_cleanup(&interface->drm_connector);
+			goto error_encoder;
+		}
+
 		ret = drm_connector_attach_encoder(&interface->drm_connector,
 						   &interface->drm_encoder);
 		if (ret) {

-- 
2.47.3


