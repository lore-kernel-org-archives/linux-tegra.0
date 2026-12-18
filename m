Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562002;
	b=l8S3vTXMdhrtvXLBS0MdEgEEDsDBSMKlxWAIJ0OHYwJYFbYWHXTepdGD3RFvr4zrD9Ju
	 Ddy/71yb6ykncRfEvSbU+VPB+EAFPtKuuwXgYZq/Ala2s2cmDwgg7oBASepdT8Ywfaj40
	 liSAeM3dNOFxEckT0gP2KplKohVatTBGBkQu7n5wqag3IFIlMbKkGUGLMkS95Vq04Uzr1
	 3m73Z5QNfjjYeCLN5c2dlyI2B0zmocgk7Qtp94NhHYRc4HLaL+I0Cj5OCfL794R7cqqJg
	 3o9Za3TW5hsn7SDcUcpc4pHfQ8K4xLzXxVkIbjqH8MotdmubFfU4IvtnQj4CphOkLTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562002;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aLrp2fUhFsGRmAZlyIVcmV+UxppuHrNt5MGo57NAYw=;
	b=bKG7ruoSI6h3DC+PomvYe6yB+4AdGejV13yvZVNKQrlaZEhawdDjnNoW/wHgOPSFHP+s
	 f1YxHZcMxAVu265dM93vUS4aBez8hEboFSX1ncUpCFwlcAJH1S3YoLVlA/DUECGylzyxL
	 euN1UT9axsgKWdaoX92oTmoNvULJWSY0v9bCM4kmP4UexXhVjQnLNUntlbkOADqP57MYA
	 HHQltl0J9K67WHqWsoIF4axS7jWQcAijBhlp/Na89elvoL7sY7dXBel2cVRy37Esup87C
	 Ela2UpY2Xs8gWj7fK76lu+9O5eQiqyyQNmvubPzeNcZ/wGuF8v/lxgaX2VEBkWxUArQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH9EC03L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203EE606A31D;
	Fri, 18 Dec 2026 02:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH9EC03L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562001;
	b=B+0scSCbgfJKjiXFTg0WGX907882nRBhPSgEJI4L419kTFZ3KDKRYNYJJXA+5GX5M/oz
	 Jf8ygtN6FTXRhbIEYPFj/RWcZ2SxrKMvlx45NQ8lTWX1CjTAgxhV47Zi+2ccXsWBG77cx
	 /7sMUItRLRlmHjBvAtBN4/XO6Ovvc3Sm9ZpjrGyeXLDsIWsjDmlB2gQJ5+tjrWZ0Xf+rV
	 IjJ/zFmMQevMbDuiBFsaFFY0v4hNuaa0t8TJqfhtXmoUYBksk+q9KQgNglLKYFYoEJIgk
	 9nPHYSe+AJscMQTxmZLxrBX/OU/b9MwKJERe8FYCP9kOKkvVzLXizGCn84YK99jQO4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562001;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aLrp2fUhFsGRmAZlyIVcmV+UxppuHrNt5MGo57NAYw=;
	b=xwcrhK61XnhqVOJ+WGkbTMMxgMNyfAZdaQ7R5NJ8I+fyxl8Sor4PoK8HM7+D3CSl3fTa
	 VLKfTDEEVDxe46c5gR/kE5ylqTYbZtcT+VCMDyvdDp1RMepBXOu3CoDM4KmnO/iqgmHGG
	 7O+RDH015FBGvHNT3QpkMcTLGC75b3Ppp9GKkEJ2rS+puNQHRZzDTDDBKpxO/zHoumKTd
	 rDUv9Myb7A5mOLa8yNMThDkvjofdoyeCrW3vyT7tQMcbv+bwb7M0+9toNAwf+7ly75EFl
	 4oftzodfAjCVwUSpfmPL8mfQP1TvEguWAriFJEK1kvh+tI4Mrba5YreL9aKFKPaJK5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2047D1F000D9;
	Fri, 18 Dec 2026 02:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562001;
	bh=4aLrp2fUhFsGRmAZlyIVcmV+UxppuHrNt5MGo57NAYw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IH9EC03Lw1ARzZYp8yiYsb1fVky8LXuXH3w9L/VqHlU+Nc1bVYNCZuPlDUGxmHAJD
	 RXlwfokPy4nlI9jBCrq+7DFHnkd/7D849KY2lQcN7PDW2Pu9prWpo2+vkLcY5sb+KU
	 lmaXFrY/8JmJ8xGd9bOca4MfMV6fOzX29IT2U/jeXZ81/ZqE/xolZs4Xn5tWGZ9+8z
	 G8nkdoqUGgQ8tNPhFlMBriWvq3IcxRh3+bksqHI86qBbH0Ya7oOltHeyLcBQL6Mb5c
	 PYOXvjFVIShLf8rjqTvqFupxPCJ3L0Bu42Ck0TRHdBxeps2ZQoBsPQLNPAhpRKNV2T
	 Lzt246TauZLRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E78C422AC;
	Fri, 18 Dec 2026 02:46:40 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Thu, 17 Dec 2026 18:46:34 -0800
Subject: [PATCH v2] soc/tegra: pmc: count the Tegra30 LP1 CPU power-good
 time in CLK_M cycles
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
Message-Id: <20261217-tegra-pmc-lp1-cpu-good-time-v2-1-c654a2177d71@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0Jm7RhaAxhX3sOwaMsAY4Q2bSEaw
 t1t8QLmr17y8v4GgTxTgFuxgaeVA9s5gTwVYEY1D4TcJQZZyloIKTHS4BW6yeDLCTRuwcHaDiN
 PhFo09bXUparqHlLBeer5fdQf7Y/Dop9kYk5mY+QQrf8c96vI3n9Pq8C0SppGdcm+qLvzNtr5P
 BG0+75/AQs/4mPYAAAA
X-Change-ID: 20261122-tegra-pmc-lp1-cpu-good-time-b17680b0a56f
To: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Joseph Lo <josephl@nvidia.com>, 
 Stephen Warren <swarren@nvidia.com>
Cc: linux-tegra@vger.kernel.org, Svyatoslav Ryhel <clamor95@gmail.com>, 
 linux-kernel@vger.kernel.org, Jerome Berclaz <jerome.berclaz@proton.me>, 
 Thierry Reding <treding@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7130;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=U9sBNo8h6H1DaqSL3zbpzTfKst4Jy4T27Ijpc4nPD68=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNkq8/qXVDZ/y94g1caVMeP8jf+dF1amvzZbPlPiTEuV8
 wTDDc6yHaUsDGJcDLJiiiysDYap80+wBRTqzzsEM4eVCWQIAxenAEyEvYPhn+7nlW9XNK+dIfHd
 VmljzscLZg9fqboYcXUY8jbYT4oSP8Twz1zywsTlbJ3frkx+/+5t86++prDQJWt7z68K2b60t5v
 3ICsA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

On Tegra30, LP1 entry turns the CPU rail off through CPU_PWR_REQ and
switches the system clock to the 32 kHz clock, with an SCLK burst policy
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

Add a PMC SoC flag for this and set it for Tegra30, where the PMC then
uses the CLK_M rate for the power-good timer in LP1. The power-off timer
keeps the 32 kHz rate, since it runs before the wake-up. On boards whose
CPU rail stays on in LP1 this only lengthens the power-good wait to the
intended time.

Tegra20 is not affected: tegra20_switch_cpu_to_clk32k() leaves SCLK at
32 kHz until CPU0 runs again, so 32768 Hz stays right there. Tegra114 and
Tegra124 share the Tegra30 LP1 code and probably need the same flag, but
this was not tested on them, so they are left unchanged.

Tested on a Surface RT with a 7.3.1-based kernel (libre-tegra tree) and
nvidia,suspend-mode = <1>: CPUPWRGOOD_TIMER now reads 24000 instead of
66, and LP1 suspend/resume works (20 of 20 cycles in one boot, woken by
the RTC, the power button and the Windows button; resume takes about
0.3 s). Mainline does not have a Surface RT device tree yet.

The problem was investigated, and this change and its description written,
with the help of an AI coding assistant; I reviewed the change and
tested it on my device as described above.

Fixes: 9c65b8463f41 ("ARM: tegra: Use clk_m CPU on Tegra124 LP1 resume")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
Found while getting LP1 suspend to work on a Microsoft Surface RT
(libre-tegra kernel tree, https://codeberg.org/libre-tegra/linux/pulls/10).
The Surface RT device tree is not in mainline yet; the maintainer of that
tree suggested sending this fix here.
---
Changes in v2:
- Limit the change to Tegra30 with a PMC SoC flag: Tegra20 keeps SCLK
  at 32 kHz until CPU0 runs, so v1 would have stretched its LP1
  power-good wait to seconds (Sashiko review).
- Fixes: 9c65b8463f41, which added the SCLK burst to CLK_M, instead of
  95872f427eca (Sashiko review).
- Look up CLK_M only on ARM, the only user (Sashiko review).
- Split a multiple assignment (checkpatch --strict).
- Link to v1: https://patch.msgid.link/20261122-tegra-pmc-lp1-cpu-good-time-v1-1-152c7ad6113a@proton.me

To: Thierry Reding <thierry.reding@kernel.org>
To: Jonathan Hunter <jonathanh@nvidia.com>
To: Stephen Warren <swarren@nvidia.com>
Cc: Thierry Reding <treding@nvidia.com>
Cc: linux-tegra@vger.kernel.org
---
 drivers/soc/tegra/pmc.c | 39 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..fa2ee129fbba 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -419,6 +419,12 @@ struct tegra_pmc_soc {
 	bool has_usb_sleepwalk;
 	bool supports_core_domain;
 	bool has_single_mmio_aperture;
+
+	/*
+	 * The wake-up interrupt bursts SCLK, and with it the PMC clock, from
+	 * 32 kHz to CLK_M before the PMC counts the LP1 CPU power-good time.
+	 */
+	bool lp1_wakes_on_clk_m;
 };
 
 /**
@@ -432,6 +438,7 @@ struct tegra_pmc_soc {
  * @soc: pointer to SoC data structure
  * @tz_only: flag specifying if the PMC can only be accessed via TrustZone
  * @rate: currently configured rate of pclk
+ * @clk_m_rate: rate of CLK_M, if it clocks the PMC on LP1 exit
  * @suspend_mode: lowest suspend mode available
  * @cpu_good_time: CPU power good time (in microseconds)
  * @cpu_off_time: CPU power off time (in microsecends)
@@ -474,6 +481,7 @@ struct tegra_pmc {
 	bool tz_only;
 
 	unsigned long rate;
+	unsigned long clk_m_rate;
 
 	enum tegra_suspend_mode suspend_mode;
 	u32 cpu_good_time;
@@ -3139,6 +3147,16 @@ static int tegra_pmc_probe(struct platform_device *pdev)
 		pmc->rate = clk_get_rate(pmc->clk);
 	}
 
+	if (IS_ENABLED(CONFIG_ARM) && IS_ENABLED(CONFIG_PM_SLEEP) &&
+	    pmc->soc->lp1_wakes_on_clk_m) {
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
@@ -3168,6 +3186,7 @@ static int tegra_pmc_probe(struct platform_device *pdev)
 #if defined(CONFIG_ARM)
 	mutex_lock(&early_pmc->powergates_lock);
 	early_pmc->rate = pmc->rate;
+	early_pmc->clk_m_rate = pmc->clk_m_rate;
 	iounmap(early_pmc->base);
 	early_pmc->base = pmc->base;
 	mutex_unlock(&early_pmc->powergates_lock);
@@ -3525,6 +3544,7 @@ static const struct tegra_pmc_soc tegra30_pmc_soc = {
 	.has_blink_output = true,
 	.has_usb_sleepwalk = true,
 	.has_single_mmio_aperture = true,
+	.lp1_wakes_on_clk_m = true,
 };
 
 static const char * const tegra114_powergates[] = {
@@ -5141,27 +5161,40 @@ void tegra_pmc_set_suspend_mode(enum tegra_suspend_mode mode)
 
 void tegra_pmc_enter_suspend_mode(enum tegra_suspend_mode mode)
 {
-	unsigned long long rate = 0;
+	unsigned long long rate = 0, good_rate = 0;
 	u64 ticks;
 	u32 value;
 
 	switch (mode) {
 	case TEGRA_SUSPEND_LP1:
+		/*
+		 * The CPU rail is switched off at 32 kHz. On Tegra30 the
+		 * wake-up interrupt bursts SCLK (and with it the PMC clock)
+		 * to CLK_M before the PMC counts the CPU power-good time, see
+		 * the SCLK burst policy set up by
+		 * tegra30_switch_cpu_to_clk32k(). Count that time in CLK_M
+		 * cycles there, so that the CPU rail has ramped up before
+		 * CPU0 is released. clk_m_rate is 0 on other SoCs.
+		 */
 		rate = 32768;
+		good_rate = early_pmc->clk_m_rate ?: rate;
 		break;
 
 	case TEGRA_SUSPEND_LP2:
 		rate = early_pmc->rate;
+		good_rate = rate;
 		break;
 
 	default:
 		break;
 	}
 
-	if (WARN_ON_ONCE(rate == 0))
+	if (WARN_ON_ONCE(rate == 0)) {
 		rate = 100000000;
+		good_rate = rate;
+	}
 
-	ticks = early_pmc->cpu_good_time * rate + USEC_PER_SEC - 1;
+	ticks = early_pmc->cpu_good_time * good_rate + USEC_PER_SEC - 1;
 	do_div(ticks, USEC_PER_SEC);
 	tegra_pmc_writel(early_pmc, ticks, PMC_CPUPWRGOOD_TIMER);
 

---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261122-tegra-pmc-lp1-cpu-good-time-b17680b0a56f

Best regards,
--  
Jerome Berclaz <jerome.berclaz@proton.me>


