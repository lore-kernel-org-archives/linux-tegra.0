Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484078;
	b=AO3Px+dSGrfcgDQzVv+NMa3C0WXWmVsHFOBRCR41FsUH9ogKHvv0qU3gmlJzQZnd/gWJ
	 2scUBOfEd8Xt2lgbwh7OQiJ89InKdykcNXNqGJr1zsxMDb/U+D1jFBSSIQcLXzLNnuzii
	 0qUh+R3CeIYjvUZiwSXvq9RYYj3GuKEyc6sfbwicjXQR6/NPnj3EEpxqwULrYKyl/Ndsz
	 2J4TIR3PGPJy2pyPtFQCDqzz+GlJSc/rpO8No8fgMycYzzpxZwOgKcO4BgMEcn73pyL3W
	 8kncKq7pMo8xaGTu3/2wovFfxg2w+pHjIlc3x55d4rnOmMhAClQYDdSm4jCkOB7aC8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484078;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=/0qBHwQlnpFONizzIIZDwrzNyMaE+Zgyb+h6t0+L4uY=;
	b=PBcHhWpQ1wltHJThGdU0B7OJkx5rQBRHTCRnXiu8KlFd4SCCfIDzWn5AjyMBNQjYn7f3
	 8oJ4bpKHxdAzCa/GXk+EuWWPcqZI3CgK+jy5S2VYqZKVMF2eS92fh4xRPwUlWFC+lCV7h
	 iqUMENwxQEZFoYnf0zBoW53noiUpwy3LFiPuNg4Uh8qBz1I+TQdDdo9Abj6GAUGDp88sb
	 XW2F/HmBZ+n9bHLcLXnvH5OnwemKgMNCTDjsQSVl/2ndo5C56np6Ul2zDWLhQ6PGSF8nr
	 UpOi1hk2Wyty04EBuqPx023dT6bG7A1s9RCiybSrFJ106BvODcsZFDgskIzFtMDQmbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqtHm9z7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E4F606A31D;
	Thu, 17 Dec 2026 05:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqtHm9z7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797484077;
	b=kTpKdY/EuUhvu3zo+VdcybcYk6on3Jp7DBxmM3NGxJ+U9evGyME/ndPN/l6Qpl3NxZMI
	 EU9+ZwIASWrY0cQ8nz9O+tkQp1yVzdYk7+oVLi6OYT3XPURBGaNKdZLgSja18YOfpxunv
	 etgnr8fR+Ep06PXZN3rW5OpVpQl2OK1G8YB3Oj1W480li3+XwV3Y6nRKN/nKJo/6fnzUy
	 Dl3Jxd9HTTjBtOu8xX6DmNgJscyRZmDhW8fD6xxAIwd8xxM6Z7Rmz5OtWtenFV+bi1Hhp
	 +y+FRrf7p6c+efWe3x/oK+1c2YbxOuit6IBO72CGSzKJx6VSktoegsBOdIcdvc0v2Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797484077;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=/0qBHwQlnpFONizzIIZDwrzNyMaE+Zgyb+h6t0+L4uY=;
	b=HciWzgAtWpU3HJbZ75lav5euqkNqp8Qw1hXfyyRTMZ3ZG80Au4winZVQAxZX890FVibP
	 iHSZzwFEjYlWZ2ietjT50mD0f/slm/iSKdGwXFjL0vzkQU235AUhwb2kDixxprxKh/G9k
	 EhLeZloMVh3KwXo6WxoWuWi+/0jgDQxv7TzVvE4zhkMMOuR99rlxdaIltff/XWvtxNyZv
	 YnUzbH5vmkBwMy5EFl91xX5UcGL14MFXB5Vpqvvs9N7q+SyMfSTzICtO6TuPvwmFXj5Vk
	 9sTT/dS39SwydK3XGQ6ArdVlfJB5BGs9IBeHpblxql+poPpYidUT33ydURrRUWXN5pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04B021F00936;
	Thu, 17 Dec 2026 05:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484077;
	bh=/0qBHwQlnpFONizzIIZDwrzNyMaE+Zgyb+h6t0+L4uY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PqtHm9z7MwgiUqaZwVlDQt666Slrg5S6AZPGNxLhcoldkz1RfTzOWm86T03lqwX2x
	 wYzsf4aldUhZOA4N0qbzIKm5y7cmq5iAfig+brPaQ59SO6qCFkP64zxg9Ls/qLwqb+
	 Zew+/Z25Ps2Sj31Od0iUFX1B/Zzv04W2djcGuknFarO0yEfNhOmNEHXGZ7xVetXDfT
	 kItBLoD9BogDwjM4B2/o5ghJ6pm63cUfNmSgHFgOSt/JxvRU0j3ElI2JSezV5ZN3Yv
	 iKGCQeBTLogJ4vYpKhr8h3up32Ufb1J6eKEu9i+pVgbms8FF/jYQdZy4Id2U7Zn9zp
	 lGziy+aDkW4vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A8AC54A68;
	Thu, 17 Dec 2026 05:07:56 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 21:07:44 -0800
Subject: [PATCH RESEND] soc/tegra: pmc: count the LP1 CPU power-good time
 in CLK_M cycles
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
Message-Id: <20261216-tegra-pmc-lp1-cpu-good-time-v1-1-5b23543160fc@proton.me>
To: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Joseph Lo <josephl@nvidia.com>, 
 Stephen Warren <swarren@nvidia.com>
Cc: linux-tegra@vger.kernel.org, Svyatoslav Ryhel <clamor95@gmail.com>, 
 linux-kernel@vger.kernel.org, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5330;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=Iks3EaGyfgJdkGxn+XM+vwFPr377vJAvVs9B4aUk/cs=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnKedrVmhWN8qdTJ4fdnL4/yL3Stnfyyw/aZ24v2/5Id
 m2XuYVJRykLgxgXg6yYIgtrg2Hq/BNsAYX68w7BzGFlAhnCwMUpABN5IcTwV/7FZ9Hp+yy7p7k/
 kJKLW9G//NJm36fL6rO9kl6/c2yfNInhD9fLCb73zobrfzsRN737kvXZn9m31s6V+RzF/CxeybZ
 PihcA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

On LP1 entry the CPU rail is turned off through CPU_PWR_REQ and the
system clock is switched to the 32 kHz clock, with an SCLK burst policy
that moves SCLK to CLK_M on the wake-up interrupt (see
tegra30_switch_cpu_to_clk32k()). The PMC counts its timers on its bus
clock, so by the time it counts the CPU power-good delay on LP1 exit it
runs from CLK_M, not from 32 kHz.

tegra_pmc_enter_suspend_mode() converts nvidia,cpu-pwr-good-time with a
32768 Hz rate for LP1. On the Microsoft Surface RT (Tegra 30, CPU rail on
the TPS65911 VDDCTRL, assigned to EN1 = CPU_PWR_REQ with a 0 V sleep
voltage) 2000 us becomes 66 ticks, i.e. a few microseconds at CLK_M
(12 MHz). CPU0 is released long before the rail has ramped up and never
runs. A snapshot of the wake path taken while the system was stuck showed
the RTC interrupt pending and enabled in the LIC, SCLK in the IRQ burst
state and the flow controller out of the halt state, but the CPU0
partition still off and the CPU reset handler never reached.

Use the CLK_M rate for the power-good timer in LP1. The power-off timer
keeps the 32 kHz rate, since it runs before the wake-up. On boards whose
CPU rail stays on in LP1 this only lengthens the power-good wait to the
intended time.

Tested on a Surface RT with a 7.3.1-based kernel (libre-tegra tree) and
nvidia,suspend-mode = <1>: CPUPWRGOOD_TIMER now reads 24000 instead of
66, and LP1 suspend/resume works (20 of 20 cycles in one boot, woken by
the RTC, the power button and the Windows button; resume takes about
0.3 s). Mainline does not have a Surface RT device tree yet.

The problem was investigated, and this change and its description written,
with the help of an AI coding assistant (Claude); I reviewed the change and
tested it on my device as described above.

Fixes: 95872f427eca ("ARM: tegra: add common LP1 suspend support")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
Found while getting LP1 suspend to work on a Microsoft Surface RT
(libre-tegra kernel tree, https://codeberg.org/libre-tegra/linux/pulls/10).
The Surface RT device tree is not in mainline yet; the maintainer of that
tree suggested sending this fix here.
---
 drivers/soc/tegra/pmc.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..f4931dc876d0 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -432,6 +432,7 @@ struct tegra_pmc_soc {
  * @soc: pointer to SoC data structure
  * @tz_only: flag specifying if the PMC can only be accessed via TrustZone
  * @rate: currently configured rate of pclk
+ * @clk_m_rate: rate of CLK_M, which clocks the PMC on LP1 exit
  * @suspend_mode: lowest suspend mode available
  * @cpu_good_time: CPU power good time (in microseconds)
  * @cpu_off_time: CPU power off time (in microsecends)
@@ -474,6 +475,7 @@ struct tegra_pmc {
 	bool tz_only;
 
 	unsigned long rate;
+	unsigned long clk_m_rate;
 
 	enum tegra_suspend_mode suspend_mode;
 	u32 cpu_good_time;
@@ -3139,6 +3141,15 @@ static int tegra_pmc_probe(struct platform_device *pdev)
 		pmc->rate = clk_get_rate(pmc->clk);
 	}
 
+	if (IS_ENABLED(CONFIG_PM_SLEEP)) {
+		struct clk *clk_m = clk_get_sys(NULL, "clk_m");
+
+		if (!IS_ERR(clk_m)) {
+			pmc->clk_m_rate = clk_get_rate(clk_m);
+			clk_put(clk_m);
+		}
+	}
+
 	err = tegra_pmc_init(pmc);
 	if (err < 0) {
 		dev_err(&pdev->dev, "failed to initialize PMC: %d\n", err);
@@ -3168,6 +3179,7 @@ static int tegra_pmc_probe(struct platform_device *pdev)
 #if defined(CONFIG_ARM)
 	mutex_lock(&early_pmc->powergates_lock);
 	early_pmc->rate = pmc->rate;
+	early_pmc->clk_m_rate = pmc->clk_m_rate;
 	iounmap(early_pmc->base);
 	early_pmc->base = pmc->base;
 	mutex_unlock(&early_pmc->powergates_lock);
@@ -5141,17 +5153,27 @@ void tegra_pmc_set_suspend_mode(enum tegra_suspend_mode mode)
 
 void tegra_pmc_enter_suspend_mode(enum tegra_suspend_mode mode)
 {
-	unsigned long long rate = 0;
+	unsigned long long rate = 0, good_rate = 0;
 	u64 ticks;
 	u32 value;
 
 	switch (mode) {
 	case TEGRA_SUSPEND_LP1:
+		/*
+		 * The CPU rail is switched off at 32 kHz, but the wake-up
+		 * interrupt bursts SCLK (and with it the PMC clock) to CLK_M
+		 * before the PMC counts the CPU power-good time, see the SCLK
+		 * burst policy set up by tegra*_switch_cpu_to_clk32k. Count
+		 * that time in CLK_M cycles so that the CPU rail has ramped up
+		 * before CPU0 is released.
+		 */
 		rate = 32768;
+		good_rate = early_pmc->clk_m_rate ?: rate;
 		break;
 
 	case TEGRA_SUSPEND_LP2:
 		rate = early_pmc->rate;
+		good_rate = rate;
 		break;
 
 	default:
@@ -5159,9 +5181,9 @@ void tegra_pmc_enter_suspend_mode(enum tegra_suspend_mode mode)
 	}
 
 	if (WARN_ON_ONCE(rate == 0))
-		rate = 100000000;
+		rate = good_rate = 100000000;
 
-	ticks = early_pmc->cpu_good_time * rate + USEC_PER_SEC - 1;
+	ticks = early_pmc->cpu_good_time * good_rate + USEC_PER_SEC - 1;
 	do_div(ticks, USEC_PER_SEC);
 	tegra_pmc_writel(early_pmc, ticks, PMC_CPUPWRGOOD_TIMER);
 

---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261122-tegra-pmc-lp1-cpu-good-time-b17680b0a56f
-- 
Jerome Berclaz <jerome.berclaz@proton.me>


