Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912055;
	b=eSHYlWNFyWEDzHxYKHb3INBRj2fOcUxazVGjMybHASKRmnrFiF/VuhRaHfmAEcjUni3h
	 jJWSKQ5Fh04iRprnIX9ibQo42EbuQwtmnH1UuvYOWpU5tiAa4ZUpCJ4d0eNdXTTzNN5MG
	 07xeyP08GFM//ue3SmK0HcH38UiQ+KDNoWcWvDx6Ou+qhp/PuZLft7IelaO81Boau+oAC
	 FuyuCMbDxgmd26Of+QamTctARUdvoxI/7e6KnpsC2UEoppewpp2Htc54/eEYAmexYaXRy
	 FCq2t0VhaoiSjLfvNDUVDccN3EKDLSFu4Y/K3MwsdYtrpAcz9r9SHtIncrpruqk6Agw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xB5coP5U6Ll+Ssu2rFA+Hom3eL+QFIqRipg9Q1zZKMA=;
	b=uhluwXNLth816N+zKVGsD3Wr1eb0OA28kMDKRM0yERwlVmqqqzXxt3uhfcQoJIak/pgb
	 AV30x/fl0edl0nQdCGHbVH792iWs7ZF0kGYYvfAuLS2ZleKKTEK32fhr+opWv13UcHXIf
	 cEr5Hi/HhLtJcQ7UaLLz2FtoJRPKYRe66qcDJxpXCFSR/XaHSEU+uetykHR+iSZrP6ENp
	 MtbpkIcTSnnqOThjeakjqQIoPU4qQ7SfwmKbkaLUlROTnVphkfL+7AN8a/CBYSlN2rBDq
	 GZzPKRFMENAEu0n+TprCVa1t0PqyIGW10JaXBu4I4NPJmlAENubdSFXkKuaBChxBloA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ns/X0697";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C54B606A31D;
	Thu, 10 Dec 2026 14:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ns/X0697
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912055;
	b=xkXSJ4dqw0R7g+z71VOPyhdv9FDT+O2dbvsoQbfsO8P5feNzyW+0MqHNIGyJVo7UHLRz
	 bgRsQU7eOkB1l7IibDMtqUUzpguYeVXTwAfK725z0r8tgQljRzW5+kr8iYOVWkawW4OZG
	 8Pn1Q7yh1RlCo5pHFLcTt5EcMC3oiEdpvyE9Nfw8v/t2NYXhfVKAmxajiFv4QtU2asTHZ
	 c8CLPS/ggLDn4N1bIF9PyaojmqAaHMyIB4K1N4GEn6y+22Ovm26kCmJ6HRruMDmSy9aJM
	 YwNcxVTX7BJUNX1dOuMSwrYpT/bC4LUmw3KIa5P30vuTAYaHFd1UsnzvBJHt3DXuJwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xB5coP5U6Ll+Ssu2rFA+Hom3eL+QFIqRipg9Q1zZKMA=;
	b=XdSKA93QbPSTtKp5NCmnKJpBy9/JjqBSgLvQbwmiwaS0sVcz1o7rGzcrqEHbjpNuErmw
	 bhUjv2okqakLvvw8knohCzMBvsw5tE5SLV58asS0nZht4cEJEldgVmQiQz8xHAYNHl9LO
	 4zhi+9slEIYnPHyszdJ2gIuSCc7k0GZeVG6sShL6b8L06bWcafA/LkZqmHArePOKpnCdB
	 63XCQdCNfNwtUJIkGOxiMIphxGAsEjjY2/Z0ibbIszoGeC4dboqJ/8MgYSEpayZMe6bDr
	 AEq9WUMB9sqLoJYx+H7VEUE89VNxfXeSnw+WO+cmvjeHLYWeLlLvjCAB960IPTD8Eow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F9A51F0092B;
	Thu, 10 Dec 2026 14:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912055;
	bh=xB5coP5U6Ll+Ssu2rFA+Hom3eL+QFIqRipg9Q1zZKMA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ns/X069750MTIm2tfCx4P2fMn7GuzO0lCeTHg8D1TIl7uio2PF+uNbvYfXq1bp5gU
	 9IQrooyHH5dNW+xaNQwYYKHNkWpA44alklo+gjCaYkoiaEJfMbzpeG57so6GkpQmg/
	 iJLxi4Zk/zZNsh3Bib2iYn5qC1vvv5vBsyRrcub0GRgc4TZQfJwguW9H1w8OUyyJRj
	 RpusU+CvUKJugCW8lXkmtFaTShd3kJTV+FV+xWq7kSEIWnQzmD/nXtvwXUjpfxcStV
	 253yWzeed//nD1JSa2YVzaj+233tVxf0zx4OTLqMCCsqfKz7cxM/0gur16l5UQP5T5
	 bCXIHUh6rQzOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD2DC52085;
	Thu, 10 Dec 2026 14:14:13 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:12 +0000
Subject: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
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
Message-Id: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
X-B4-Tracking: v=1; b=H4sIALOzGmsC/yWMwQrCMBAFf6W8s4FNkFr8FfGQZrftFholiVYo/
 fdGPc7AzIYsSSXj2mxI8tasj1jBnhqEycdRjHJlOHKtdZYMr4sPpsiYvDlz1xKT9Rcm1OKZZND
 P73ZDlIL7X+ZXP0so3w/2/QB2XKK/dAAAAA==
X-Change-ID: 20261210-dwmac-tegra-4d860d01a7d0
To: maxime.chevallier@bootlin.com, edumazet@kernel.org, 
 andrew+netdev@lunn.ch, p.zabel@pengutronix.de, pabeni@redhat.com, 
 mcoquelin.stm32@gmail.com, kuba@kernel.org, jonathanh@nvidia.com, 
 thierry.reding@kernel.org, davem@davemloft.net, 
 alexandre.torgue@foss.st.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 james.hilliard1@gmail.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912052; l=1932;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=KDt1BlBDNfuU4iukhhKb7Ripb4dCXlE4ysAgCCOr0dw=;
 b=GRJsmpWvDa/tbmhBz4QytgSETTLH7vyAEuU+YsCetCLKSg1RuVs+rm/JcXpmw34tRwwjKQy+E
 vRfdHcNU4XpAzw5IOFVmZgb5x0nAN6rfW3jzct4kBqOaHKmAv5Lukgd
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
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
The same reset-deassert cleanup is part of a larger change in James
Hilliard's stmmac series, which is deferred in net-next:
https://lore.kernel.org/all/20260927-submit-stmmac-reset-fixes-v1-v5-13-feec6c14dd06@gmail.com/

This patch sends just this cleanup separately for net.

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




