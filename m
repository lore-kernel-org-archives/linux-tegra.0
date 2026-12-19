Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677128;
	b=HTWBLKWjiJWjEt7SxKUFMwWoGT+8mWDdxB37QIp7fuAPIeayl+XNON6vzajtUvYxUh4G
	 P0aqUZtOZCLXZfiA9aNTPBQp12k91ulSUcbaU4037lgAc1JwhCpjJOe5u5Gyc8+bPIpxM
	 jPhakj82S76F1vLJ8v+qX3o0YLqhyGIs8x9e28TJAduTO2/lKo21eADaAyDfngvZRaS2I
	 lgtWT49OaWYDnhjnTYgma/rCozPO6W9l36+NOrfn0fjR/9gpRVNWLp7FOgA8DxTYvTB1Q
	 Y7675v6DFb56oGkIvT90wdWSaJiigiysZSL3sX+pTIqgi8akBOPfNtbAsTh8RE/Mt4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677128;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RgKv4/KhtTwoBanQBN93EKiSfr7v4Brf88aK1P6etvY=;
	b=BKqzmwICWXGYYBvNf6pURBFg1c1C4lp3CWeNGj8JHRsesnvmB0euDyndkGdHit7cPp02
	 ERwUtrY7NmmVbg1lTxKCpA0SzLAplMP9s8bsnzch0HhjnD+2owfE17cSLW/gTq1YdUD+F
	 Z6YP2MDCrBnECMjUQ/+sAWva8SXxJulXvgkMnlKcnZKjErrjqUJwwnwBOUHKI2O58IWLQ
	 mPPwS3mz2dMpCSjaiN1RdpzVpivm7DMbbTe3vYfldnFOOEGGZ7WK08FfiKFpFl2dTcACL
	 aAm95fhRoXGpdQXJXASBBgNPzHtVEMao1C7pC6KzvLeUdLKGiZUuq13h41GGV+pgkng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMa03Lz8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E595606A339;
	Sat, 19 Dec 2026 10:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMa03Lz8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677128;
	b=wwkOcgZbLYpYMbYh5U8STz3ybsShtD+uGMTGCKBl/g3S96EWxO0fja9NxQnbqcgJbxO6
	 x1A1T9XHpqWHe5Fe/c1EbhJNvdT1FvO7BNEef9uspsWd5PUX71r9JAMGZlSEgUGmH5kJr
	 qMV7FvR0ntEa3OGsilUOgTzX+deg/tVuBidmfiIBqKTVPGxY8+xTpv7fu/aySCFFoudVm
	 OcdTvFnmISmnNstShjkKZcy6S9/29YIRppLk+LCUykxw4yVbXTSDcre5ZJbD828cxRqoW
	 5+XPh/tk+bWwCE6SGPVeMhjYy3VSCTNn4jI/70j2sGZDu5th6DlhR9Qhz8vS1xR+/dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677128;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RgKv4/KhtTwoBanQBN93EKiSfr7v4Brf88aK1P6etvY=;
	b=s4YE76CEBDGad/j+/pyGaEB4O73A9zoZ8FEK8QNl93olomNn9794uC0Wop2JvAoAKD/6
	 2Rjou5oT7vo3YlVkSoEo74sBMA51h7+aYUDy4t3NxyVwpxBdqhglk0PgNroeGS5zUfuvL
	 e1w5DYo0Bzwmn2XmEouExXZ3m9Dp92G/qZ3qe8tR5H7/5VfF9mL41EOPDn9z8yN+gCI5l
	 nYxQ9JpgmqOeBfUyjZwopkMZ4UjNbDSazFyYxDBAM7cwwDhxxFvD4xBm8+v8wB7KQv9hu
	 5H/Wu5kECr/UEFAZlvbpBR7o35gvfimllShr8gUoO4eE6nHr+JIc5Ji10hL58yWJPvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 531B71F000DB;
	Sat, 19 Dec 2026 10:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677127;
	bh=RgKv4/KhtTwoBanQBN93EKiSfr7v4Brf88aK1P6etvY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KMa03Lz8O+ftvilXZmhJc4EYOLjZqe79x0IIvRftDNKOjMyhC2FZATQGdQM1Czt8p
	 9sOMSEAAKgo4lrKiCZ438jznoaZEQhauUQJS2vpjsZ5Js1murZFZe2f/7hNfuVQAYb
	 MGH0iTxBHbK7Aq+pIN999fZB1zWRqwmuJ90UC1B4tMN3F1dDd/B2d3PId866g9yP+1
	 /CIUsLbyfAzJbgMjw9UumbqsxLk5lxkY4jCpx3uLtH1V81TgzU4y+7qydG04ohuUvW
	 IQxObvNXPqHT7Ug50q2BpzdEI4lwdrxN5Oc4FuqteDAVED6ByF20lmyC+ymbHCCz4O
	 u9w5PLxxh0TxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3C3355815;
	Sat, 19 Dec 2026 10:45:26 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:45:27 +0700
Subject: [PATCH 2/2] usb: misc: onboard_usb_dev: Add the NVIDIA SHIELD
 Portable controller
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
Message-Id: <20261219-shield-portable-controller-v1-2-3cd2ef619009@gmail.com>
References: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
In-Reply-To: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 Matthias Kaehlcke <mka@chromium.org>
Cc: linux-tegra@vger.kernel.org, linux-usb@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677125; l=2708;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=tPe783q2D0CJbCe+j6G6StlyzfSELTaiwg8OpJ226bY=;
 b=lwXS6T7cJeI0MMt7m/5+L6iBu27ndt9Qi7bhYOT5w12/CCvptdKg2yLqWP1ySOViRsqgpeKCw
 Jo1tud2vrArCOl5bTPRJSQNc/F3ocGHF9a020A4OXWi26yk10SgmNQw
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The controller of the NVIDIA SHIELD Portable (0955:7203) can lock up and
then stays off the bus across reboots, as nothing ever toggles its reset
line. Add it with the 310 us reset pulse the downstream kernel uses. It
has no supply to switch.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 drivers/usb/misc/onboard_usb_dev.c | 2 ++
 drivers/usb/misc/onboard_usb_dev.h | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index 20ae3fbbf6f9..7e142e9486ed 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -585,6 +585,7 @@ static struct platform_driver onboard_dev_driver = {
 #define VENDOR_ID_GENESYS	0x05e3
 #define VENDOR_ID_JMICRON	0x152d
 #define VENDOR_ID_MICROCHIP	0x0424
+#define VENDOR_ID_NVIDIA	0x0955
 #define VENDOR_ID_PARADE	0x1da0
 #define VENDOR_ID_PROLIFIC	0x067b
 #define VENDOR_ID_REALTEK	0x0bda
@@ -697,6 +698,7 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x4604) }, /* USB4604 HSIC HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5744) }, /* USB5744 USB 3.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_NVIDIA, 0x7203) }, /* NVIDIA SHIELD Portable Controller */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x5511) }, /* PS5511 USB 3.2 */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x55a1) }, /* PS5511 USB 2.0 */
 	{ USB_DEVICE(VENDOR_ID_PROLIFIC, 0x2775) }, /* PL2775 USB 3.0 SATA bridge */
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index d08f1778647f..cab5a569bcb2 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -137,6 +137,12 @@ static const struct onboard_dev_pdata genesys_gl3590_data = {
 	.is_hub = true,
 };
 
+static const struct onboard_dev_pdata nvidia_usb7203_data = {
+	.reset_us = 310,
+	.num_supplies = 0,
+	.is_hub = false,
+};
+
 static const struct onboard_dev_pdata usb_a_conn_data = {
 	.num_supplies = 1,
 	.supply_names = { "vbus" },
@@ -209,6 +215,7 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb5e3,629", .data = &genesys_gl852g_data, },
 	{ .compatible = "usb5e3,630", .data = &genesys_gl852g_data, },
 	{ .compatible = "usb67b,2775", .data = &prolific_pl2775_data, },
+	{ .compatible = "usb955,7203", .data = &nvidia_usb7203_data, },
 	{ .compatible = "usbb95,1790", .data = &asix_ax88179_data, },
 	{ .compatible = "usbbda,179", .data = &realtek_rtl8188etv_data, },
 	{ .compatible = "usbbda,411", .data = &realtek_rts5411_data, },

-- 
2.56.1


