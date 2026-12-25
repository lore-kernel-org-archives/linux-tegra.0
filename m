Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172533;
	b=h4gHk3s1Zau5+rQfEIPr+LDzLJe+AQ09JD2Zn1mgiwuwvQZE7z3Asa5bpP4EbWrD1dCF
	 MD6sEBBDkLlQrOzWCTKNMpfk4Zkgl3a5YIbD32kbpbbHBjOKztLBdiYCfd/VOlZRzOiAb
	 7fPcPurxg0kJamPpKqgZpL6zlgPSXnwgtwDYH/vJr04GM/XWXn2bBv+h2VkMCkqYNZ5AX
	 s0RhTDChpN+/CJN8120IigSvkz8TUHnZUuyfrt9DOJ6TKN/hLi1wh/K+GsFoGnbSkbpg9
	 Ex5wHOM/PBuv47uMsOqU1avXykP1/WAoEXiz7zZrLUQnmsaIHypvnXI6HKID7ROOzyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oZgb3PoRvttHuvVc/P77x6bPN0miNV6M0zCGpJtcfSo=;
	b=3jNVrXfWhBg8NO0ZU5C8GQPjal2I83D/jfQGaadaBLB+ERGAlrvfzT7KYWqCyakFQgEp
	 gtKKarXY/HtbD2cBX111cRDGu6I8+N2k2uc4+fYdWS2/nnRkBBC/QFj4ZITGTto2fXfWM
	 uWeDH6NaRIDoyoCVSUI+PUN6/UoM2i/IqZH91h+1lqWb2uQFSiP1+cuKSilVJ4/O/mLkB
	 ACAU/mfXwhqnSae/xfjcmeuDgIJXg1RxJvaSzlEltP372oEBd3038zas3+rHK0E5IzC7y
	 4DVU2SBnzEy0ljszXKYAiebmAM+7jqDBR3HWULzgN/V/tPPwpl7S5FDfrWlS8OnXHGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huhu5cZV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8923860A2638;
	Fri, 25 Dec 2026 04:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huhu5cZV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172533;
	b=zcvSAKszeBRKNlB2hSnb73zNrOHDRt5MJYeoLJURG9DWs630xeNhI0zpC6Xw48qooTgc
	 KsFAQSmt8tKVYUGOVtRgMNhTA88pMnotJiCvfzzS2u8eXzXjJ+8iOm2BcRyxLBsf2ZltE
	 tkI/1kiYeshStMdkikZeltHpzZCHJgMskFNMJpDhtdnI4YMqbWbbWgrh5U7yi6MR4izql
	 G9XbgWV7M9VTkebGBc77k+rTC9WZE88b6WkvpQej5koCBQsy7qsrg/Lrk6u5u/tF+Y800
	 osymWUI3nVYOSOI+CaFoAkP/2XqDtrQBKJFjHP8RYy8lO9qYsA1hji7iv9ZDbWrvEzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oZgb3PoRvttHuvVc/P77x6bPN0miNV6M0zCGpJtcfSo=;
	b=y7npwmROemzOXpve/PmZDyVAaSyMku0BTNeJijSkN0uMTpgXhhb+QLiJtgWNinnijziH
	 /zcVaJ5bdplIK+oM3C5hWeyHnUomFeWZndybqRaVx1y42cABSxnL9O2pOS80hvlX+xmdQ
	 Bkt4vrhcj2qqiuscVeotSoFXYsaSObvRwJqGlbzlHSTe5XCy+0lKRWDQAW+AYNW1dq61m
	 Wnp8QxmpbJwVRGmjU91wjRLhWKHXThVeUdYev5es7VgXgDpAfEVWalQgnFmZHNHiqi+Sv
	 HiwAChnfXMWFapEwYIHh2JgSlWawNxIPtl+NKVb2Axmzou3ZCqnqslgTbF+KRhfbbnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 403D71F00936;
	Fri, 25 Dec 2026 04:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172533;
	bh=oZgb3PoRvttHuvVc/P77x6bPN0miNV6M0zCGpJtcfSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=huhu5cZVVvHkk9b5sBlmwquXTuYWhz7/lJiPT7GqV2heXIDAg6J7mV0CEl+FOixCr
	 bHK8YfPyo1Cn5Oj5GnOUgheSSkNcmjADMhkbQC/NZ1Kse2T6H+HCk4onLHjFSYfBMQ
	 lOLZFsBlF75lDvo4x5gZbQfcAvgn2V7lf3khfN49pmCosJ6peze1Du75iaKT4HcSA0
	 ypDEfHDZau79Q3m8IrPCc57ibCchnqJnV3zFc3YmXKUBBIkUGQ6BT5IXwIbE6zJQyG
	 u70Qmfn8YhHy/UMZAsoDZik63WHxpPfJE6WG3xpeXzI+ZPqBt3TXtII9oevK27iwb4
	 OPnATzRVshheQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68F125780A;
	Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:47 +0200
Subject: [PATCH v3 10/16] drm/panel: let the bridges set up the panel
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
Message-Id: <20261225-drm-panel-orientation-v3-10-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=916;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rceBK6uc4DEBB3YhvIXsZeA2913GIulLH5bfA6J/vSg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9jEvBNy7oqxnpc4pYnCj5zRBz4J3Zr3WvuF
 lZjfpkIPymJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vYwAKCRCLPIo+Aiko
 1VT4B/wNni42wDzWHCEgr5J1UvL423eqLLxfCmmMtnu1PbUZYfF+dRl3s5nkc393LAvbL34zUpL
 4z+B+87l0wrEn2VE6du4lAoqjqVdHEC2pQ70vOO4wwBfoU6qe72U/DzSNbbvT41oXTi1WyrjpZG
 EedV1IjTghqOn2z4f2YvQg/6sTOGYNVbbDp7Qsooih3fbfweox0W64JahlucVpnT2lX0rpJL19E
 Ymvb5GQuPIYO7pnPfR5zQlC1Re8rek+uE+ZWciA2cLxgnoBu7hHMxKwVTrkEYlTaZsYPV9rip8n
 rfYk/2AIWvM+JoAA7cD+UPRzBjHVL7pusHwEHOvC6zd0Az5K
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The connector created by the panel bridge for the display drivers not
using DRM_BRIDGE_ATTACH_NO_CONNECTOR is a connector for the bridge chain
like any other. Call drm_bridge_chain_connector_init() for it too.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_panel.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 26d9378563f5..ba5c55544492 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -92,6 +92,12 @@ static int panel_bridge_attach(struct drm_bridge *bridge,
 		return ret;
 	}
 
+	ret = drm_bridge_chain_connector_init(encoder, connector);
+	if (ret) {
+		drm_connector_cleanup(connector);
+		return ret;
+	}
+
 	drm_panel_bridge_set_orientation(connector, bridge);
 
 	drm_connector_attach_encoder(connector, encoder);

-- 
2.47.3


