Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176659;
	b=F8ZAZISEJKpOot2swD+cR7FyB+PFMePsY6746EA1kMP38aSzTwTxRcXr1CQlT4ZJz7q2
	 AMP/wCahuoEeKcGDiQxwNqKcyz5DKDoiWFWLtIv4J3/Rvjc12F/PFAs1aebN/6rArVtFP
	 5qNo5XE1CMNrvSZKug8g8SoaX0eCjQF4m0Ezr1CzPOum5RPhkFTMWlOjAgQb+kzhKCAM/
	 BiZ/1mspG1VzIbO1s0mcZURwq6gxrOfgftXFqZsbVE4tZaA0LZs4/naG+EmZzaIHomkqm
	 sqcpKe5S7VU9/7KYfwtuZ0P+a+rGNX+Bn1C6Dt61H+e9PaTgtxHDcj/wA19vRzy7wVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/JbryfxYfXY7arAwe4u1oR8ZRCZz7g94+1BLgTHTWXQ=;
	b=vgWZAcpFfzAGtk1oUFIiGKtlYyzK/VvIarcHXr9eUFYjc4Tn9LrQ01H1OnhlVyukHLTs
	 wpUkDttx1zGQ/Yi+TZ+bxmhcDqT6wdY5zXOLUbz5gcSZ1tYTVtEzkBDc2yDTqS7aTczze
	 hE5Ao0+tgGCcvHqfoJL85I4jqFbQampqp5qGhtC+aQZRp+OEfGQOm+1rYzQTxrmuK6QDv
	 UMqKSrdyYcSFnF7Md1m/Kk+98HhUQF6HNfzhptjFQs8Xw6twli3G6sGJBPZG36kyxc/bD
	 F13Htv8HzvlW73kHCsZ9jqJtnju1l2Xz1b58kuRhtAx0uops16tAmekEdCGttyO++Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUqDWolj;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BAF606A32E
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 15:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BAF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUqDWolj
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1617914b3a.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 07:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176659; x=1797781459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JbryfxYfXY7arAwe4u1oR8ZRCZz7g94+1BLgTHTWXQ=;
        b=IUqDWoljJv7IiNcZoJlTmSJ5UQXY8ASxVqJQf/pgbvRc7ecBRwUs/JEzQ0xs5N7EqX
         IScvviI3F7Vsc3kU+l1QpfAc2vzGiXDBZy+xC+AG0jzVcWEz/r8jExEWe1K0A9SxdzAl
         nUEK5eSfLKc/nkP/J4mPrT4FE/RcLJrgtmuaerZ6tiQLWipuUkY7Ea10aEsFIB7qvK4k
         V37lmpBKXQZ0lXoLitoZ3Cv0Ls377Lbzb49k36fsPeaufBrwDGUMDuIsV3PvU4Q224FI
         bXZc+QL3SftQ+wuBXEQzCBXVrSRvrEtTN4/sDdwam1PE/h/gOybIWtggZnWR+nGmfrXV
         +R4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176659; x=1797781459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/JbryfxYfXY7arAwe4u1oR8ZRCZz7g94+1BLgTHTWXQ=;
        b=UpZ1nSBNKAZmootk4YwtVOSFPspE46YsZiJTtOkieFbLRyY5JK4duLMNDsR/i2Nkbt
         xB2/4hdh6kHwzt8Bvwna/gOi6wHNdk8jfsH1BEQQunZ68EvxeNTLWM0u2f3spOpJqLLH
         oU1FKboKkmvPBy2z8ikdMbhsSUIIdrB1iGyiN0O6dx0eRaEgL6YVdi7M5Y084LWztnfs
         Z0Kakxmg4CeMThE0BDz3REtZk0ujt6se3Alyjh/L0sAddgxknOtpC5nmld0njtQ54FMa
         5BTaZN2/8InZuW7/1zuSRs3XL7RzUxQhVKAgWcTC+Stv2t1/+BzV7sLYxWXCQg1/qOnF
         PJBQ==
X-Forwarded-Encrypted: i=1; AL+hErG1H96j/4SHiuHPnPymwbXjSVW4/8G3c1L9CZofw3lBjITig5X+MOT4B7dj+Zskw9lGTXjYQvlveYEfIg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+D/43MDsLZJLG7KTASTsQA+GGRBMhMIRva5O3VFZfHUqXGsdhH
	ET8ZVBCMdJGgdgRmhu310wVFKUaQvg9TtHOVVOlKlQDW3ndExBJuta6M
X-Gm-Gg: AZFdTZdDNFpcniweuCX3eG7E2Q1BpBgILeuOOMXQ+zNO8AcDo+ZjqQg4FTQYtbhkQg2
	NlDsj23Mnf0TJIMKNPC3prfxsKpV7e8F+SG04gXx9vmr7R2XvCW2H1hY+MXqK6r+f9LZm8FdbE0
	p5pOPpgK9OClLkKJrXGxI0bnFgea0/B1dgxQIYFH1Eg4oUCPhlSHROe0ckTZTzMY2riogVVPlrF
	/UqsWX1JZhtHHdYUY1qVEdIgPTVLEuhBqRcsB+ZBmXQJT8DDQHbzPkyzTvvR3z3kMXdiYLC0Bm4
	dBQdv9KS76CUVcnoRFLlne/0lEyvvse9r7dfQWISp+tWn1SXxcvSYx9nUUKXfRjo3NJ4qvgRDoD
	d7cCDC84aL6Hx08KBvbYPOqsYAe9jLApoUavBWvbcCuECqb5eZeWkwDKmisx7QA4OnVEGZSe5d6
	2UsdVEUgjC7RdPUpb405OpB6etQ4UzJNdCiqxb0JbX+RBeBZ4x2cSKO4rdBxnHHM/8YYIV2a+4M
	yGNCWZmcOTqWbZUXPAwc4EHQT2uGabIK954zZm004ZkEFNeZ/R6gqo/FQZjzOeuiPugeqN9LS/Z
	JQeHR+Cm/8fACZoozxcEWNtplGHecmy+rEwOkjmMSsd0VfpNfaeG+a3SJDWc19zIPOxizj+ozCd
	6ts3vSMOtUWiF9GojR8Psjf5jnpviajjbDS/PM83vDWnxd8+wCxtjJtXeDUOWbvU8debzOG8VSv
	mXUVf4e2l4oEswF62kWns2Xh95G3HE0oM2ZMeXTskzd8hNbgW2Or8KvlyooYmDUcdUSCs=
X-Received: by 2002:a05:6a00:4613:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8e9ea5d7673mr2613256b3a.51.1797176658703;
        Sun, 13 Dec 2026 07:44:18 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:18 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 1/2] clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
Date: Sun, 13 Dec 2026 07:44:13 -0800
Message-ID: <20261213154414.98684-2-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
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

The Tegra114 clock init table programs PLL_A to 564480000 Hz, but
pll_a_freq_table has no entry for that rate. clk_set_rate() fails,
tegra_init_from_table() WARNs, PLL_A is never configured, and audio on
Tegra114 boards fails to come up. On a Microsoft Surface 2 this shows up
as:

  clk_pll_wait_for_lock: Timed out waiting for pll pll_a lock

PLL_A on Tegra114 is the same PLL as on Tegra30, whose table already has
the 9.6 MHz-input entries for 564.48 MHz and 552.96 MHz (the 44.1 kHz
and 48 kHz audio families). Add the same entries to Tegra114's
pll_a_freq_table; both stay within the PLL's VCO and comparison
frequency limits.

Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks at 564.48 MHz
and the sound card probes (along with the pll_p_out1 init change that
follows).

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
---
 drivers/clk/tegra/clk-tegra114.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index f1bca81b7776c..01c31f62bda16 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -357,6 +357,8 @@ static struct tegra_clk_pll_params pll_p_params = {
 };
 
 static struct tegra_clk_pll_freq_table pll_a_freq_table[] = {
+	{  9600000, 564480000, 294,  5, 1, 4 },
+	{  9600000, 552960000, 288,  5, 1, 4 },
 	{  9600000, 282240000, 147,  5, 1, 4 },
 	{  9600000, 368640000, 192,  5, 1, 4 },
 	{  9600000, 240000000, 200,  8, 1, 8 },
-- 
2.50.1 (Apple Git-155)

