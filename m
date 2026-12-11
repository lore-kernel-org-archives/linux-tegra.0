Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796995133;
	b=zSr26u5Fv9U3LoPhPAmpD8lru2AhcdKSS9E++bfisH+DV5jBCbwAoKPhsQ1pdPWjFwRI
	 yX8P6Zna4IDeCKQK7h0Si5evmeydGWW3klFyGbSKPYzdbDurO+HLb0uj75jior2Rwsj0V
	 OdnMjIJ3XTw+pWyUEzilJb1ZBCukXJD988HXr/8JINOIsfT/5XT6CAlNn4wxgi48sQUKQ
	 5otan36T1duWHfBEQ45whI20UV61ptHmxNjoP7WgtocLZ17XfHeq++yfMmS9r0+9145OY
	 fzg4yMBAFF07SODHCc6OBE+6fo1owCac3iQvUPg7MspDQ3tGNDGnl+pX0rD7/YdXaKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995133;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nr6WEMP/pC4vY7ctLYxvKVZP2qyD3SpPucGa8PHTVgs=;
	b=z74loPNYBS7DCNXsdPh/q9LG8zFoc1gyPUgt3cj3p8il0mGyI8AmKEFvh4E9qwQy5sjj
	 742FjUuOBddVCTedarX17zg2rddAvE9xtUpSpzBbdYVKeEf6ehwb3iWIgeGSzuMARqAQF
	 uEb5Vw50DB7BKhYjkPcy1VQXzWg83FyFcZ5D7lsbIyS4Tqq8XvMQOx/PXUoeuZTfHrJYU
	 tpmIeYpJUSvsIu0TWFMzGKynais2HXmjuRySu1J4B+IfinASicLq+OxlprnmHfm0hkMFp
	 k5yUG5TAg6u+axzo0+8moAgL9AeQUkrU8A2LRoGtVRVkruVz9UWvVTcRLHeZLLnp+Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkbRsD4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3835606A31A;
	Fri, 11 Dec 2026 13:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkbRsD4Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796995133;
	b=3AsaqJn5Cgl0gf86pfaS9TTGlOIhJiGOTXenN4B0TYQBqveQQkiPUFU6LXrsSAD3lSxm
	 tIWLmBSF1069uJ8wrihfthTj7nQsobcI4nLV+xSkUWA+zqE4zKO54IifhqaEwfFng4Ey4
	 J/VjRdeZpVMHwei3VtZiKcK/ny9GMVl47/ij3cfRIrmLJIfuEYoojnmqurthjplO4N40v
	 jFFMaOYHw/isxCVu+5m5iTy5FnWQ/WhBz9MNHn+VAXHgAxUTgltRtBENXy2NeiIzRybUK
	 SDVPKLcrrcRm7PXASjih2tnX7yGHWnDaL616NGuyNWMMKlMaBkFNWWlNkk0+zkXA/Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796995133;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nr6WEMP/pC4vY7ctLYxvKVZP2qyD3SpPucGa8PHTVgs=;
	b=1JP1z3+/sFxv1BUmkbh/bPZ1957c5wCJJsk92o80OyXTLkFWdAW8RuzNFGBFlBzdgPWW
	 6RliftNzAirVfF2sBh2xfOuv8lUNQ2yLlA4PTsqtbYRInoRoWkXRnigNtfgFF2twZBjRu
	 5+2q0vrktq3aTiK1hnNFeOYmUY8w/EcLTxD0DZTLaUIQ5/1f8uTkaBeSGz5mUlH9klgbm
	 Qi0jqW7zOjPpsKOz2aC5DDhgIctVkajN8b/PLPaOHiF/7oUFwgUGRpubgzg1p4XfZrZno
	 YRNbcjmyIeGin1cMcz5hVA62GZ7EEZWxwHsPfLG+7M9zpibG/urUe8/2mbRhzyfrlwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EE001F00A10;
	Fri, 11 Dec 2026 13:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995133;
	bh=nr6WEMP/pC4vY7ctLYxvKVZP2qyD3SpPucGa8PHTVgs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LkbRsD4QDLUbps/u7N5/i3Aw8vDzP+TpCIaFV8z6boHeAv+L4fY8MQeLtcWeOmlWr
	 cim0ZhpRwpZRuOy2ps8dQcEpBGOvtBeCEBH0I76Izhe5zLROMXoYQTO8M4Irz6pKVw
	 FfwdAGr8t60qPq9gfWON278DiADLIxGGeV9DTzmNjICLj2m0CLJdALo6EIKtmpRH92
	 OLzcEueE5M8a73YND6EZ3CtgjV+2ad0zCRTrTukgWeiIhGVBWzOB0Mp8caokz1hO2V
	 64KuerZJQrCdJiM/sNbeTr3AqYx6XihxEfFGKzbJ9uu5ACZNcAYtbPBhNl77zPsIAY
	 Yrj77GpRZgcqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACE7C52801;
	Fri, 11 Dec 2026 13:18:50 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 13:18:49 +0000
Subject: [PATCH net-next v2] net: stmmac: dwmac-tegra: Disable clocks if
 reset deassert fails in resume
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
X-B4-Tracking: v=1; b=H4sIADn4G2sC/yWMwQrCMBAFf6XsuQtmlVr8Fekhpi91BaMkqQZK/
 920HodhZqGEqEh0aRaK+GjSV6ggbUPubsME1rEyyUE6I8bw+H1axxlTtAzf966Toz/hTLV4R3g
 t++1KAZkDSqbhb9J8e8DlbUbr+gOFB828eQAAAA==
X-Change-ID: 20261211-dwmac-tegra-ef88c623f4e7
To: jonathanh@nvidia.com, davem@davemloft.net, kuba@kernel.org, 
 p.zabel@pengutronix.de, maxime.chevallier@bootlin.com, pabeni@redhat.com, 
 edumazet@kernel.org, mcoquelin.stm32@gmail.com, thierry.reding@kernel.org, 
 alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch
Cc: linux-arm-kernel@lists.infradead.org, james.hilliard1@gmail.com, 
 linux-stm32@st-md-mailman.stormreply.com, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995129; l=2065;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=usfJrBUMEJyCu9PLGpHvrAekgNGG1LNlr7Y5Jx0KlsI=;
 b=mbQX4Qf66zDbNWLdRCskYxxLlqv4JcYi/jZkk+YdtN7LV81lKCky6+tgSRX9Sz1pk7XUCUomo
 hyYSidzOuK+ATzCsixqYqa1d8Xkgng5oIFh9hE0oeAZ/clGotxCzGFn
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

tegra_mgbe_resume() enables the MGBE clocks first and then deasserts
the MAC reset. If reset_control_deassert() fails, the function returns
without disabling the clocks again:

	err = reset_control_deassert(mgbe->rst_mac);
	if (err < 0)
		return err;

The later error paths in the same function (the TX lane timeout and a
failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
the clocks stay enabled only on this one path.

Disable the clocks on this error path too.

Found with a static analysis tool and checked by hand.

Fixes: d8ca113724e7 ("net: stmmac: tegra: Add MGBE support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v2:
- Target net-next instead of net and drop Cc: stable, since the
  failure has not been seen or reported (Maxime).

v1: https://lore.kernel.org/all/20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com/

The same reset-deassert cleanup is part of a larger change in James
Hilliard's stmmac series, which is deferred in net-next:
https://lore.kernel.org/all/20260927-submit-stmmac-reset-fixes-v1-v5-13-feec6c14dd06@gmail.com/

Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
index f786b6ce4480..102faa960d0c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
@@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct device *dev)
 		return err;
 
 	err = reset_control_deassert(mgbe->rst_mac);
-	if (err < 0)
+	if (err < 0) {
+		clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
 		return err;
+	}
 
 	/* Enable common interrupt at wrapper level */
 	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);




