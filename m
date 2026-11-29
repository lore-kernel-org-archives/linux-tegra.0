Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939006;
	b=yFn4hJFPCM+8lh/YgijxzNRVrwykUQ7P82M/GcFv57y/nurpmCiJ8+zsw3xy1dZva5g+
	 0apfYg6rh2Wfcth3lmgdWxz5MPrIL4V8QQj/AXx/SV30jKMaPwV93DH2UFd2sSJ6omi2l
	 IwtUiaWZlUO1knl2tvwQXyPiLa/INkJgcQ33aLluVXRA8wJ7vVbIR5fTG/EX/XfAm2nDi
	 ITW75nwt+rCQ+f7dUYD42vwMgR3M+AQIVpsPjwd1ldEHTYdBdmSx6WOHp/1ZCfz1HbR+5
	 tuaNltGjhjoK1rfX1lh/+7JeJR1bsDlmZw6g0MVdE1h222HMd7Cvng67lnJNU+Gcfew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
	b=ZCx+XHmo0G57B8fZMCfSXoKkwYOGW3jiOGmoc64/JRLECV3ExpnFh3VwNe574nmO6/zk
	 xSwQMB/482vA32+4wHZzQzZAnzeABkpkQIuqhM7dgrDhrFsQGE5CvcrYrZu2uL1OE6s0n
	 kdjcRmuX2VEbK0p7y8Gwz9eZUDWqOqM6gs7EYzRZZVeGAT8uW/qmH4rM47LVAi7o1jykA
	 Drsmo+ttkfFc7HjnjBf+4pn/eYw9XsTzN5sdOhS9H4q3dAAVHu3dszoguZgCaTnNRcvLg
	 2BIYwVPhVIu+TlWgmehNFIeNgGCWLZCW6CRQfI3n/sO98zfL1JbJeNurxse9hckuI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUx1t6kI;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D388606A31C
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 07:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D388606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUx1t6kI
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4d198f1a591so9310328b6e.2
        for <linux-tegra@vger.kernel.org>; Sat, 28 Nov 2026 23:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795939005; x=1796543805; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
        b=VUx1t6kImI5a4MjaY9pf8LNXprvnqcDI9I6BY9pfhFKOwyN4MgfFPAIBWB0w831c6G
         tir9BzM/7tJFKwG2Ix00/JNW4reo/3fgsvNmufbKEGF2x4cSN90qSifJUlRnDoJo8avT
         0Twoyo95prrcAy+KrLX7Zzy5zwSqozUTLBLsV6F1GFKTtusuBYrRkEkJJg0lhrCo5Tza
         Y7mbyhYMPR6F+kKxK2Fz0bsNjFEuunrdtExc42FUgGSMIWotvVzeOpIFXNjKEf8ouE7S
         GfjqYTkB2J44s9bIoLVNWjmLeHsR8p228eDq/9GzLYTtrJxW13nz3e1QobNTteWykpqS
         WzjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795939005; x=1796543805;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
        b=FhvD02qMWpO24702meoy7R2f4JgS3yHy02tI06VVBgcW/LxqcKxBPSPwYx7g8dGabh
         Xq6NCjGLXRSY3VahXQeaztYdNur8muZU4TETIFtLl6ixzS9/TtzCQBFjna8Muq7vLdc1
         40vD/B5WOPpKC1qHhP6WETE/yga1ZyPrGAp0wfu71ELNJbT8qFsKaTkvXyeGFDEHYvUd
         M7/LzNESXiDWg40e4tvfoCUtgI28ceT4wmEYXpm6/Yn+OCNsFHtDcs4VVXEqIN1Odgit
         g7clJzllFCDBU2iPyhTDCBmRXfQpLIhq/90l4vs+vW6uyKMy1OtEhwGhikjCczritE+n
         ZSeA==
X-Forwarded-Encrypted: i=1; AL+hErEigNFYsdVo/OLyHU0KPpuHBOtbe+Au1Oey+Bihck4qM/GbBjwfqJgue/VEdG+znOiPgxmm8yCT30MPHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8C7YYpm/Rpj+Vy7xwDFnPLFJ+N3rhTbPgDwgqax2QDBhu4T8ol
	GaX2nBD7SaC34gYOoLWuz4Ql3Azuor0nUKVKyWod8CCv7PPrcaA8v5vx
X-Gm-Gg: AZFdTZcoSbHkezOGO8rVT/stwzXC5CWi7xiWnmQKsuL8DP2rFXeqLzKupH5BCvoiGwn
	ZHllrDZUKLvZ+M1BmK4MWPHW8COt5rY2fXCS0q+2D/6ZVmKnZgAMDC8SRHiDo1YzwrXcwBzM8Th
	gB0h5uJffoeXRtId8kd+iSgYqah+aN/x3UDKgXJKHVUgsYfuiraXwTDJ0H2+3euFHpBJOWnrwWY
	cDOSyO0eAxdiUi065LqUlz+YxgiULgDQxYq0RYIBF5fl3GhsQcsj5pdfQVKRuueU47TJA8ItoHh
	lqj9l3QTnT4s5Gj9QE0u62BKjQ7/mrKCqpJd3DNBybAgk9WVAiA/sCPDSuIdnZh94xO74WO7EsR
	vXecKobjplN/3BUHv2UugZekAhCaMDhC54AWxvqkdPEI0UVZh+WDrzDSRZi4tVcvixt7VdfaU8Z
	fxbhkwlGos3uFmmvVW0+1PV9q9FMSVKlwR/Ehi3VaGbDbT/8DCgNKKMSKEgMFa9Zg7os5eaB8+s
	k6uAx6xKm58xLcPhPo9Ty6KOKKEmevFeGSS8htodaQduQNAOayjyqHof30/xYbwPrn9z+KIA3ys
	+xI4EuN35chkD4L1ToPknR2fEv9OwhxDOU55nCeN8t9ayHzA+lzSZoVjNCIB9n7PNA72kml+eb7
	bnBmswM9sjfCwAJ7ZriBm/FJeTLOdkTl9vTBN9Xh4nVG+g6ib6MRokKgzUTB16iXjxcW/aV0mfo
	s6pHXhBFj9vIkF5cZ1E7Wz1xSR2aS/4NSBHplGACZyZpDlaGHWZyIuzw==
X-Received: by 2002:a05:6808:4f0f:b0:567:c773:39ab with SMTP id 5614622812f47-57a0aa2ee51mr38536625b6e.39.1795939005534;
        Sat, 28 Nov 2026 23:56:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35055486sm21105639b6e.12.2026.11.28.23.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:56:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 29 Nov 2026 00:56:38 -0700
Subject: [PATCH v2] mtd: rawnand: tegra: drain the IRQ before disabling the
 clock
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OSw7CMAwFr4KyxpCkUD4r7oG6cBPTGtEUklCKU
 O9OAmKP5M34WeP3EoE8UxD72Ut4Gjhw7xLo+UyYFl1DwDax0FKXSskNhHvdcYRIjUdw6CywvyV
 Eb/uHg0FBKU/lalfIot4akTxXTycePz+O1ZeT5EwmZnG+qDEQ1B6dafOqi3aZzUtHY8x5yyH2/
 vkpOajs+fXZ/tEnjQJt1huJdoVam0PTIV8Wpu9ENU3TG9+pB/4EAQAA
X-Change-ID: 20261107-submit-tegra-nand-irq-teardown-v1-60f649303b8c
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On unbind or a late probe failure, the NAND clock is disabled before
devres releases the IRQ. The handler signals command and DMA completion
before its final write to the interrupt-status register, so it can still
access the controller after the clock has stopped.

Register the runtime PM cleanup before requesting the IRQ. Devres then
frees the exclusive IRQ and waits for any running handler before dropping
the PM reference, on both removal and probe failure.

Fixes: d7d9f8ec77fe ("mtd: rawnand: add NVIDIA Tegra NAND Flash controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Manage runtime PM teardown with devres so the IRQ is drained first
  without an explicit devm_free_irq(), as suggested by Miquèl.
- Link to v1: https://patch.msgid.link/20261108-submit-tegra-nand-irq-teardown-v1-v1-1-2c570ad4a22c@gmail.com
---
 drivers/mtd/nand/raw/tegra_nand.c | 43 +++++++++++++++++++--------------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/drivers/mtd/nand/raw/tegra_nand.c b/drivers/mtd/nand/raw/tegra_nand.c
index 199b3a8e552a..4f9c4aa75ed2 100644
--- a/drivers/mtd/nand/raw/tegra_nand.c
+++ b/drivers/mtd/nand/raw/tegra_nand.c
@@ -1143,6 +1143,15 @@ static int tegra_nand_chips_init(struct device *dev,
 	return 0;
 }
 
+static void tegra_nand_disable_pm(void *data)
+{
+	struct device *dev = data;
+
+	pm_runtime_put_sync_suspend(dev);
+	if (pm_runtime_force_suspend(dev))
+		pm_runtime_disable(dev);
+}
+
 static int tegra_nand_probe(struct platform_device *pdev)
 {
 	struct reset_control *rst;
@@ -1180,13 +1189,19 @@ static int tegra_nand_probe(struct platform_device *pdev)
 	 */
 	pm_runtime_enable(&pdev->dev);
 	err = pm_runtime_resume_and_get(&pdev->dev);
+	if (err) {
+		pm_runtime_disable(&pdev->dev);
+		return err;
+	}
+
+	err = devm_add_action_or_reset(&pdev->dev, tegra_nand_disable_pm, &pdev->dev);
 	if (err)
-		goto err_dis_pm;
+		return err;
 
 	err = reset_control_reset(rst);
 	if (err) {
 		dev_err(ctrl->dev, "Failed to reset HW: %d\n", err);
-		goto err_put_pm;
+		return err;
 	}
 
 	writel_relaxed(HWSTATUS_CMD_DEFAULT, ctrl->regs + HWSTATUS_CMD);
@@ -1197,31 +1212,18 @@ static int tegra_nand_probe(struct platform_device *pdev)
 	init_completion(&ctrl->dma_complete);
 
 	ctrl->irq = platform_get_irq(pdev, 0);
-	if (ctrl->irq < 0) {
-		err = ctrl->irq;
-		goto err_put_pm;
-	}
+	if (ctrl->irq < 0)
+		return ctrl->irq;
 	err = devm_request_irq(&pdev->dev, ctrl->irq, tegra_nand_irq, 0,
 			       dev_name(&pdev->dev), ctrl);
 	if (err) {
 		dev_err(ctrl->dev, "Failed to get IRQ: %d\n", err);
-		goto err_put_pm;
+		return err;
 	}
 
 	writel_relaxed(DMA_MST_CTRL_IS_DONE, ctrl->regs + DMA_MST_CTRL);
 
-	err = tegra_nand_chips_init(ctrl->dev, ctrl);
-	if (err)
-		goto err_put_pm;
-
-	return 0;
-
-err_put_pm:
-	pm_runtime_put_sync_suspend(ctrl->dev);
-	pm_runtime_force_suspend(ctrl->dev);
-err_dis_pm:
-	pm_runtime_disable(&pdev->dev);
-	return err;
+	return tegra_nand_chips_init(ctrl->dev, ctrl);
 }
 
 static void tegra_nand_remove(struct platform_device *pdev)
@@ -1233,9 +1235,6 @@ static void tegra_nand_remove(struct platform_device *pdev)
 	WARN_ON(mtd_device_unregister(mtd));
 
 	nand_cleanup(chip);
-
-	pm_runtime_put_sync_suspend(ctrl->dev);
-	pm_runtime_force_suspend(ctrl->dev);
 }
 
 static int __maybe_unused tegra_nand_runtime_resume(struct device *dev)

---
base-commit: ec1e844b9486302a488abc03ea918db60709766e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261107-submit-tegra-nand-irq-teardown-v1-60f649303b8c

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

