Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452854;
	b=zaiGqRMSQG3iWnZZkefJbIfdKkQk9Kzw/LMnnXillc/uD/hivpjfSiCRpEsGH+nieT8U
	 ccaNmPoAKjYvIYfNhsQrF/f2NzMyVZo75WsAN1EcWnTEMH5ig4q8cr+45HijQ5uG2/9dh
	 PH8KUXK2R1SBY4NHgjjpeTs0ZjSXc1L7AxCEAqFUg589ALH79lDOxtFDyEXw+QtOIdkld
	 4WbAsjBzZhpHOK4JXj57HPXsXJrWyw8kRIOev/Yo3Bp7JFURCD7131J+Kx3iH5Phjd0L7
	 vUluMotDXAb5DjXBzmFicut+1XPVWvUymEyTDL9OrwqJ87OmssuKb57qMzvMNxdE3BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j5eV0Pn4JHYG9qVjJVNa1OoGLsZ6swBf72OV8rl2CWk=;
	b=PPn/D9zmJZwCI9R0JvpZC6hYKT1KvQBj+PZOk9SEbQEMn8PBfiQk4+eQ4QAkTKDqlQQr
	 uyOHaLQbnxGCpP/Qy1wE/1so2cn5arLbt/vXDSMx12n5EpQGaaLeMYUGnDWRA1Wxx8MGs
	 3g3VpziGSvQLSDCCXIT8cPuJoY6ij/4GRvZaDyLKH3xYmcptDE0HqFbvuZ2NYInEc5AOF
	 Sl+ClVCQ3quVZ1EoMx1OYsyvZwHB/g5gr0IYuvRc4kk73wSlFykuGocpla9F/MxWXMPKb
	 x7YUpZBmjLDXl4pniYyJwkJ325/j5frIm1IGVHzM+VC3ex8ZvPnKvoGaxX/v8Mw5Y6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3h3Sojv;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0FF606A322
	for <linux-tegra@vger.kernel.org>; Sat,  5 Dec 2026 06:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3h3Sojv
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso2092100eec.1
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 22:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452853; x=1797057653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5eV0Pn4JHYG9qVjJVNa1OoGLsZ6swBf72OV8rl2CWk=;
        b=L3h3SojvKzroJudmrSixi4r4PzOhtUPKpfD85fZupo1C4kFLz7UOo1Wh9Wi/lfd50j
         cy5B2tIIta7l01YDMi4cH1lPDpX9pHZ2fA9Hnt77l95GAcfTyz9XRgQ8hsy1JdfMQtmg
         dxj2goIdqhBy+G0FKxdyaT0AdHbO2s7dE/C795wc/oqhXw4SpqIq19xcBWLsDM1a/Tew
         2emghOGQZ7R9XX9swtx0TM+b45HyME5EhdlDJKOQOme/IC5+I06NDgH46e1UjJuj8WFH
         EyyWy4XsAQMUi+gpRuD3QDxHKiMsCdnz72LFzaeBW5j8L2GZsQLtPWdx8FswfRsPbY8b
         nCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452853; x=1797057653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5eV0Pn4JHYG9qVjJVNa1OoGLsZ6swBf72OV8rl2CWk=;
        b=vZeLBpY3pCfUF5H07ejReVAwOzQDW2K3fvFhsdQqwpFPlldS0VjCI1JWeRB1JdU7LB
         O0UhbBJRUDz+xSQ22NKglPANMPN/ZAGMQrxVsbr/WyGrhd4M6TGOLDf4K7TilwzlUsCK
         f5cNZWJJl6s7zsrK0XII5vNBRQ8qydTsNPGbEgUmDmnK1iBqoBDUj8v1fC4k4sWeSJly
         Mi6/EZf1RNIFjojFB0Z+bJ4LG10T1CHRUrH4Dfryyo/IZtMM+azsP18/4ydVtSXNTCMM
         9BCJqeQ689WuSBJ3HOfGmSecsV5aEROaSYdHlaYRmUuj5ivIrBZf5ATfmONBmJG19unK
         JzcQ==
X-Forwarded-Encrypted: i=1; AL+hErFPzD6wzsYkNkGyxDwZ1tOtYuinidGO2enCXHtDEIztX9F/sXne4Zvg+ITeqi7xRX25qokow3WUJHa9eA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2+Xttwnnfsq2YzvGovuqS/xaRN173nIo9bd8yRcvWPXFVBENj
	D+LiHwgIRsXw4gtCjH0WUstxAlb3C6f6Adb8t3aewooe5yN5liQ/if1Z
X-Gm-Gg: AZFdTZe4pUDHQVwK8sobdTYQLpNxwXr/GSqHU5HW8y4im61QgIXXTTuOGJ6oC30DgWi
	DOq2iddODcet2IrTTiwrAmSWbwFMq0+jMNOyR4VkNHkEa3cisFZDL3lAbTUb0jxSOJfU6ZK14X9
	g3M/Dl/neeynxyH/RO/5R4rGT5vJA3dftZyHS1O3DnnhNLgAOtVhjuu/zr1XCKabo+2h/rrDmlZ
	V9p6cUypnAimRqcaN5qxOohgR6E/hhr1aq2/swtOfAdbwVuOtcY7sAx4YPL3cjH/mE53zyzmI+I
	RnKvMkJ+Zah0PQzWCAIFkYhc4pKtufvjilfXUFH2EtdQDQOpPUZXZ1WE4TJf4Cyf1g/8aeqhUuX
	l3mCPKDM5vKbeAZuseiYEDvE4PEXCvf2PM/MpCTPQIwIROueFBuWQCrv6ZQEzbjveW6JdHimMBf
	38FvVWDcuYlm9iU2MlKksaKVjENFW9eMa/NkwZq0+JTRhiCSpT5HbgDfSgq3Nn3flfjV6KDdWYY
	X6cMWd5gjWjCQcERV/4a8DQyLlphf4PGOybb+JrxvUah5C/y7sivhSg848bnjZeLIENV2EZOfL7
	srS61YZejOrdOsJPYoaI9vPsYf9eN+GEJ785iiANvxGKHySrf2NE9KPQzXM97Cci2k/HYPkLxo/
	SRcG7wPTYEUozgw==
X-Received: by 2002:a05:7300:e5c4:b0:381:761b:f335 with SMTP id 5a478bee46e88-387520b79afmr4377499eec.6.1796452852762;
        Fri, 04 Dec 2026 22:40:52 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm15931649eec.25.2026.12.04.22.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:40:52 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: tegra: tegra124: Stop clock init when the preamble fails
Date: Fri,  4 Dec 2026 22:40:43 -0800
Message-Id: <20261205064043.2526214-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tegra124_132_clock_init_pre() returns early when it cannot map the CAR or
PMC registers, cannot allocate the clock table, or cannot set up the
oscillator. It returns void, so tegra124_clock_init() and
tegra132_clock_init() run tegra124_132_clock_init_post() anyway. The
postamble then uses a NULL clks table or a NULL clk_base. An early init
failure turns into a NULL pointer dereference instead of a boot error.

Return an error code from the preamble and skip the rest of the init when
it fails. The Tegra20, Tegra30, Tegra114 and Tegra210 init functions
already stop at the same points.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 08acae34e8da ("clk: tegra: Add support for the Tegra132 CAR IP block")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig;
    arm64 defconfig; arm multi_v7_defconfig), clang 23. checkpatch.pl is
    clean. Not runtime-tested, and there is no reproducer. I do not have
    this hardware.

 drivers/clk/tegra/clk-tegra124.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/tegra/clk-tegra124.c b/drivers/clk/tegra/clk-tegra124.c
index 6c46592d794e..5dc1d9ae9f14 100644
--- a/drivers/clk/tegra/clk-tegra124.c
+++ b/drivers/clk/tegra/clk-tegra124.c
@@ -1451,9 +1451,10 @@ static void __init tegra132_clock_apply_init_table(void)
  *
  * Register most of the clocks controlled by the CAR IP block.
  * Everything in this function should be common to Tegra124 and Tegra132.
- * No return value.
+ *
+ * Return: 0 on success or a negative error code.
  */
-static void __init tegra124_132_clock_init_pre(struct device_node *np)
+static int __init tegra124_132_clock_init_pre(struct device_node *np)
 {
 	struct device_node *node;
 	u32 plld_base;
@@ -1461,14 +1462,14 @@ static void __init tegra124_132_clock_init_pre(struct device_node *np)
 	clk_base = of_iomap(np, 0);
 	if (!clk_base) {
 		pr_err("ioremap tegra124/tegra132 CAR failed\n");
-		return;
+		return -ENOMEM;
 	}
 
 	node = of_find_matching_node(NULL, pmc_match);
 	if (!node) {
 		pr_err("Failed to find pmc node\n");
 		WARN_ON(1);
-		return;
+		return -ENODEV;
 	}
 
 	pmc_base = of_iomap(node, 0);
@@ -1476,18 +1477,18 @@ static void __init tegra124_132_clock_init_pre(struct device_node *np)
 	if (!pmc_base) {
 		pr_err("Can't map pmc registers\n");
 		WARN_ON(1);
-		return;
+		return -ENOMEM;
 	}
 
 	clks = tegra_clk_init(clk_base, TEGRA124_CLK_CLK_MAX,
 			      TEGRA124_CAR_BANK_COUNT);
 	if (!clks)
-		return;
+		return -ENOMEM;
 
 	if (tegra_osc_clk_init(clk_base, tegra124_clks, tegra124_input_freq,
 			       ARRAY_SIZE(tegra124_input_freq), 1, &osc_freq,
 			       &pll_ref_freq) < 0)
-		return;
+		return -EINVAL;
 
 	tegra_fixed_clk_init(tegra124_clks);
 	tegra124_pll_init(clk_base, pmc_base);
@@ -1500,6 +1501,8 @@ static void __init tegra124_132_clock_init_pre(struct device_node *np)
 	plld_base = readl(clk_base + PLLD_BASE);
 	plld_base &= ~BIT(25);
 	writel(plld_base, clk_base + PLLD_BASE);
+
+	return 0;
 }
 
 static struct clk *tegra124_clk_src_onecell_get(struct of_phandle_args *clkspec,
@@ -1561,7 +1564,9 @@ static void __init tegra124_132_clock_init_post(struct device_node *np)
  */
 static void __init tegra124_clock_init(struct device_node *np)
 {
-	tegra124_132_clock_init_pre(np);
+	if (tegra124_132_clock_init_pre(np))
+		return;
+
 	tegra_clk_apply_init_table = tegra124_clock_apply_init_table;
 	tegra124_132_clock_init_post(np);
 }
@@ -1579,7 +1584,8 @@ static void __init tegra124_clock_init(struct device_node *np)
  */
 static void __init tegra132_clock_init(struct device_node *np)
 {
-	tegra124_132_clock_init_pre(np);
+	if (tegra124_132_clock_init_pre(np))
+		return;
 
 	/*
 	 * On Tegra132, these clocks are controlled by the

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

