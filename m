Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797681527;
	b=Bwoafcvmcdz2eza9am4ZAeM8bPk2wAVz97+Bs9w1HCSR/+rOZkahQrWYotIIxg28WWjp
	 HEpQyaog8U1kqADNwbT3dY+APjuOGhR12fCmvLdN7aWN+x+RWqTXGxPzJaiWYnOwgbMsu
	 WLzRhkcKkr0wFV8tN9ylceAXLV7qwlbSIBf242gOyp5Y7ApasAcbOuorCJy3fN3/75Lq0
	 s9AZWhNRH+399sizlz1HIFCP1CRKX7HkYv96hIQKYcrV53hV7HMV8bggDj/QBbLIPPDkq
	 SQ0DDn/hMDoydxPsFi6+hW/MiTRbmyU0DlrUGFYNiXegHb6LrS8StBJotFAHx5R8NRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4UJSzASEp45f44rTXkwzJmLJQC7b62DePIPAlvYBd88=;
	b=La6VNmzfZv0WZmgucq8pW73evGe4gw+H+xEBTo+xK8Pw1YesHMHO5A9/VQuxEjmt+2Cw
	 4NOZS9p/cdLdFKVHQda9PJS6FG3IwptdLvw/+PRB9P/ZUCiuBKCO99CpseWcdx2s7YVvf
	 gGrnFza10oHs8kyJROCLEueF/6lq0mqQuxrT6XJiCN6fLcDlDZc8/DCdbu7d+b2vUqwX6
	 1sbjTt290ds/+D0rrPLEKGzyNyObahY9/hnn7I6j+I0ciOrBr3H+Pww3ciIE5UEIIPn0c
	 /MKexm0yDKSbI5BcwL/20Hpo/piGr5TYnNvGzDm64DR67y03XXV1mUqpY1aq81a2N/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4mjIc2p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DAB606A32F
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 11:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4mjIc2p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681526;
	b=xl9lfDKx76hqvgGP0s/h0K2DPXpi1Se2mtVBUZvxSBQ30QH0JCaIxnO2npAGM4O00SbM
	 LuyBwb2Q5JScX3ZvoT/kvXR9FWjQnKbR+AheAAnweSA4xLfW6bEmLiwW9StPyZXpRmQ/a
	 BlgZ6KxGS3Gq5jmaXEg0D8EPUSbzTQGBHPlN28nZZfBM7zfCiYwK9Qt5KZnmcYJE1cv+9
	 x4FQxD6Ms49v+mMY3ofYwwNYCAKVvTB5t8RMyBJCmUpddIGUHfCnRSMkPxiWzQlRH+kM2
	 3P/QQ10r4qj2vc7O2mOHEYTs5BceoUqjBFyLkgjU03lbUB/w0+h14n0svRu3fIVJuoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4UJSzASEp45f44rTXkwzJmLJQC7b62DePIPAlvYBd88=;
	b=d6XxhtZxDQ1KornTitUCdcl34etf2Prg57Vd+6rU/ym9f99/yElK2+3PN7IpJkI/Xl3x
	 WzYny2TON9KX/HM+/R4VrtTg10VZRkMh3RGdXWlBUAMnIh5Jz2MWa74B4+PvV3Wqwrk/x
	 7xaCHSVGqKgMUHrpD4rNfPEGxxChLH0LNsRsKhgdrYpKwHZ+0IZbpwBl3SiGwP0J0HhCb
	 GtZAxfh+vFiWYS/EGz8A6zdV1siZULAUVOQ2IaUrQZsb9lrc0fV+p8GovHt/GysR6+U6L
	 gOpC64HmANTfs33ROy8YC2bIOvVT9Z+/GJVYr1MJ2kNvJf5bhYYKgitZ36Owzy3HMDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F8DC1F000D9;
	Sat, 19 Dec 2026 11:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681526;
	bh=4UJSzASEp45f44rTXkwzJmLJQC7b62DePIPAlvYBd88=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D4mjIc2pyDsBbdWOzyolNkyelogd8OBeMP+I7+UkKpcAH8HFGacDWQMtZsO+Z91Hd
	 h2mDHFHJBLV/9ggH3MiAq6Qd4ZS5HIw6CvniyWIVT8CEaNQESsapCBWaKevbtDB9Ph
	 F5HeU5QML+FlhEX2ED+Mqr1/LOb8gWN8unb7SPqT4CrpfEHg8ha2uxVZ6Hs5kGlHzX
	 kvUMWwpP1jbazPrukqbsMSNZt8u85/AMlnDIk9HxKoQEV0lpVZxqzzy9W8VYde6hzT
	 /OFj2wZruWNDSOffoxDdwBLeOCmUXYfBx38WmoveHN8afvbsy54MWMAEFXzBCTRQeO
	 LZw4n+6qH8Slw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C092F55857;
	Sat, 19 Dec 2026 11:58:45 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 18:58:45 +0700
Subject: [PATCH] gpu: host1x: mipi: Release the clock on power down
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
Message-Id: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf92BTNBAcxVxkaZjHVtrSaoIp
 XcXdfk2b0PVYloRaUPRl1V7zIgkDSFf0zwoW49I8M4H8dLyqkNJfLfFOE8jT5pGdqE9BHcMknp
 BQ1iKXuz9W0/nv+uzu2levxX2/QMLkvABdwAAAA==
X-Change-ID: 20261219-tegra-mipi-clk-leak-069460561ad1
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 Thierry Reding <treding@nvidia.com>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681524; l=1731;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=MJLJWDqyrfHLBtqKcLfNwrjc/L6SKJr6qSssHiICxwc=;
 b=Wpo1Np+Tp7ace9v8OnhMAMc+LnwBoau1n/FSGrkgz19+TiWialk1kh/w97i30uSjDi7uLHI7e
 Ldf8Ja2OcN8AFEuy8rsnoEiZc2XnlrjQwpYFf8vWhfoOW0Z5gsWyfbk
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

tegra114_mipi_power_down() enables the calibration clock to write the
pad registers and never disables it again. Every power down leaks one
enable and the clock stays on for good.

Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when unused")
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
count of the mipi-cal clock in clk_summary: it went up by one on every
panel power down. With this change it is back to 0 after boot and after
each panel off/on cycle, and the panel still comes back.

Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
separate patch for the clock driver moves it under PLL_P_OUT3, which then
stays on because of this leak.

Tested on top of v7.4-rc7, build tested on linux-next.

I wrote the change. The Claude AI assistant spotted the growing enable
count while testing, drafted this commit message and ran the builds and
the tests on the device.
---
 drivers/gpu/host1x/tegra114-mipi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/tegra114-mipi.c
index 49ed05d1a623..06130d453b9e 100644
--- a/drivers/gpu/host1x/tegra114-mipi.c
+++ b/drivers/gpu/host1x/tegra114-mipi.c
@@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_mipi *mipi)
 	value |= MIPI_CAL_BIAS_PAD_PDVCLAMP;
 	tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
 
+	clk_disable(mipi->clk);
+
 	return 0;
 }
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-tegra-mipi-clk-leak-069460561ad1

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


