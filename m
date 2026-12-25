Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798182898;
	b=FKcj1+Ag7oaHjSrHs3olFAP22gzzW6iTFPxgulZw2zSFaVihLkwINLNmrhIQsLEqgWUg
	 UblFsjrUHsEAUhFYZI735EcObPcKFYHdG8qkKJDCW9zZsFwe07w9dWVCa1G8wHOrUN1RG
	 zHsFfpqZ9req9tYoUod3YCd6bsvxAQwzEWNgo9Gy8aA5K/NquEDcUoJ5uAL/4YsuEjiFq
	 NHnGUpNgOJ2lOGWPKuseqwObPPRLyoAYbR+XJc/vDMXDX2He4WXh65NEhl1Udd8y5gWgP
	 1uOlmGbH46gZX/fKENanLBovFglpIbYp0Kh0+QaHyBoCRcHVyQYex+hMygPVZkH+D5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182898;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8B1dmqpmufz9pm1gJCfLMNzmXLAaXlUZ2Jcz+BA29P0=;
	b=m+zDUq9VTrpnJIHjGePwzK/v6RZE3PyRuCvn8FLp3y31JS3XOb75JJsgYDwjUh8Z/bdH
	 GiJLPetNdUUWDJIJZcBH7fr/CpoMdJv3sZT5BoUnKEn7OCtJIuDwFDIXhqt7ktH+Itol5
	 JQ1LqMp8IAwCEyt4FJLEgw5fqcPgQvPM2539rcWJGCQa2hj0u96OFW2bDA0IblyQ4VpFc
	 5eCnAMVd4Qbm/BGdd8TigHfskufXagQ35GXQFY/sXLiIdBofeTTU/GA8br//waWdIZy7u
	 Z+Edsrs9Q8zjWAvk2FUvEGrU+S/CXRFS92f0rqQWhcsds/3vDtRDYQU12lEt4jiLBsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faHdHMt6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD99606A31A;
	Fri, 25 Dec 2026 07:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faHdHMt6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798182898;
	b=niI5JpyRXFPmf3WDF2DU1/COscdxNKaqXpULwoZhvD4PtMf0g1KTmX8pBbcCspz318bx
	 tupLWjLlzzKXj7JSJA66IQ/jQIKfRewdxdlxGZjrJmmE9bFZLVcIpLIVsFXQeRj+jipnA
	 zzctO1mcqfgEoFucVsIESkeCYp9tADnublDgVA5Aey84sM9J2vvCRC0HxUIgKhDrUNqsu
	 zDfA4NFuCKEnlMPnO4JO/lAZ9cokZ0GPLFYnTsJJYfVDi/F4IX7seWJyjM9FNWYAsDb6T
	 H07hdTkfuVJkGGcoSyWTysw+5Y0kpILxtqA+EgZU8AmxH831N4bpgTkdZ3t/R0ficKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798182898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8B1dmqpmufz9pm1gJCfLMNzmXLAaXlUZ2Jcz+BA29P0=;
	b=dqKQFkNApGSzOr/DambUQXq9rt//TmodA71FVnHaDXtVzEgDePB++ZqvMwKjAEexayJr
	 WrzVyp3xCaUl/2myQt2VoIm/pDgIqElCF9PNdYUZInW67Xy9VdFcHxg5KK5VE3Tp4lbeB
	 MD3lIBtSx60czlvIqW+lABHGjndAqR5JFYRGV40GA8jj4hmD5RKXbR8Llsie69PdNwUhW
	 zS93/j4j+IMUItQKyomuLVoMlWeA1IU3hPOnnfeTNz6wsEcKG3eBh5YipTlT6Ae3oQOUj
	 WO8sfBvuYBwxgdvx0qtWmI9vDKh+IEWTnZ6Ny+/vYbjxlxKaQj+sHS6cTeibW0+kSNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D04881F000DA;
	Fri, 25 Dec 2026 07:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798182898;
	bh=8B1dmqpmufz9pm1gJCfLMNzmXLAaXlUZ2Jcz+BA29P0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=faHdHMt6PxyiG2Qp2lU4x1xLV1AacuHkrfQKluvaTaplFzJJIUIYhT5IOo4d7WBHf
	 /l/znVHcVDYkJbI4QEEfI0JtDDTyBkiTmtGxCr4pFZI+9M5RaD3U254DYtoBSLHxsL
	 6D4Ueb0w6yp7Ri+yz3s/yS76tZP+mXamW5Isx0sOHhpQHGn29+DVtpMzbkHLzo2Toc
	 zczyBGKvBSFTpRHalFBXYGwb2D+bd4Sjz73JGBSlmoGshw182uUBLfxCQy3A+VnWNC
	 czhH8XOKNxvQVaI6rcNAsoe7DH/mbUcSHZRqietVK6ygQS9ct+/AmbEo+E9CmsDQpp
	 H0LNw4vNu+U7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C66657889;
	Fri, 25 Dec 2026 07:14:57 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 14:14:57 +0700
Subject: [PATCH] clk: tegra114: Do not pre-initialize display clocks parent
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
Message-Id: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm3CFCHCVYyL+SlYJQOZjsSEc
 HdHXX6L93ZQTsIKQ7VD4k1UllhgThX4u40To4RioJo6Q9Ri5ilZY84YRFf08xMlSsaeA11c1zj
 rWyjxmniU9298vf2tL/dgn783OI4PbWWGBHoAAAA=
X-Change-ID: 20261225-tegra114-disp-clk-init-9ed28b63bac5
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, linux-clk@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798182896; l=2240;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=QizQtH/QGBv6QS9bV8XDTrg1xgTAUEXINCsaF7vibZE=;
 b=Spfl/aPhJN467SGaOo0DFio5vIJ5niOnzz2LxlAj1OUFzJpV84OnUWPTVOHvxKYQJSjFdUkNZ
 ZTPTPo2nBKlDdY4GTNVCK4whboJ7d39w84m0MB+exg+vWiMcMcakaCq
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

init_table[] in clk-tegra114.c still reparents TEGRA114_CLK_DISP1 and
TEGRA114_CLK_DISP2 to TEGRA114_CLK_PLL_P at arch_initcall.

Because tegra_clk_disp1 has no CLK_SET_PARENT_GATE, clk_set_parent()
immediately switches CLK_SOURCE_DISP1 away from PLL_D_OUT0 while the
bootloader display is scanning out, desynchronizing the pixel clock from
the DSI bit clock when simple-framebuffer/simpledrm is used.

As in commit cb98598e68aa ("clk: tegra20/30: Don't pre-initialize
displays parent clock"), pre-setting the parent is unnecessary because
tegra-drm explicitly selects the proper parent in tegra_dc_commit_state().
Tegra20, Tegra30, Tegra124, and Tegra210 already omit DISP1/DISP2 from
init_table[].

This is a complementary fix for the simple-framebuffer node in the LG
LH500WX1-SD03 panel series (v3). Tested on an NVIDIA SHIELD Portable
(tegra114-roth) with simpledrm and tegra-drm across boot and DPMS cycles.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
I reviewed and tested this change on the NVIDIA SHIELD Portable.
An AI assistant helped identify the init_table[] reparenting, drafted
this commit message, and ran the builds and on-device tests.
---
 drivers/clk/tegra/clk-tegra114.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index 392eacf91e35..bace0c657eac 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -1151,8 +1151,6 @@ static struct tegra_clk_init_table init_table[] __initdata = {
 	{ TEGRA114_CLK_HOST1X, TEGRA114_CLK_PLL_P, 136000000, 0 },
 	{ TEGRA114_CLK_DFLL_SOC, TEGRA114_CLK_PLL_P, 51000000, 1 },
 	{ TEGRA114_CLK_DFLL_REF, TEGRA114_CLK_PLL_P, 51000000, 1 },
-	{ TEGRA114_CLK_DISP1, TEGRA114_CLK_PLL_P, 0, 0 },
-	{ TEGRA114_CLK_DISP2, TEGRA114_CLK_PLL_P, 0, 0 },
 	{ TEGRA114_CLK_GR2D, TEGRA114_CLK_PLL_C2, 300000000, 0 },
 	{ TEGRA114_CLK_GR3D, TEGRA114_CLK_PLL_C2, 300000000, 0 },
 	{ TEGRA114_CLK_DSIALP, TEGRA114_CLK_PLL_P, 68000000, 0 },

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261225-tegra114-disp-clk-init-9ed28b63bac5

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


