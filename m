Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790191;
	b=yGEMrMM2SZ7fvfdvCmTjNlCoifIa9buWJvIL81ButQRtca7TeJLMJZ/E+wW98G/Lku9F
	 iFCX/efoEVhrToo1lp3WWY14nUTu9INNmDuowZWAkWCtlISzkD6navZJcZ8Osj0e7Fgup
	 U4S1YWDwspfSKQwSNFN+/Ib85axoMDkVv+cRBMBzMagoP6kmyzRJWOwBIplm9uLHrt6tR
	 4Hu+xShcIuNJ02vNc0zSPQ1ItkWwudLFj6L3wzRzwVEmiOu4pgqz2hbCEtNHktNOeVl7k
	 oqQUnkYSlEcKZfqTbixfzI9vUijPFuD4LyucYi5gQMOXk/mc7Gcs980JtCNXRuSLVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LRSw36xwb5rQlfC3BEdj+ATx4EgGwjJyUAcwU8q2CbI=;
	b=uTcAYn3HPBK2dRN14wPK/I2QSexmB36jgPGn7BBwGS/ggmPaZLbKTj1VXYw/ZZJ8PPWo
	 rFySKeKv7IhViNkgTsANW0576jY9+6liRcgk0kk4fwXV2uL3YmwRfKgLAF8Ew4tzODX51
	 x1YCb3PXtSJ7RrIlPDhI5+jtZ5dtl3qlykyfKmEVAWLv+sA53OKQmTF+Yo/FZskiYjV8B
	 SYJ5I9FdaDF6dnO8ZMpCDTlI3JloZneVEP2/3LNMwFVoo3qpUx5EIkQg0FDv9bEiz5rVL
	 g+bILlQhyY4iwGlWmrfpE7cdmhsil+FzZmj6u8aLWNOti6+MJGwtXFBw4iKjTYcJnzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ccg1UoDA;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080DF606A31F
	for <linux-tegra@vger.kernel.org>; Fri,  1 Jan 2027 07:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ccg1UoDA
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso66624521fa.3
        for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 23:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790189; x=1799394989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LRSw36xwb5rQlfC3BEdj+ATx4EgGwjJyUAcwU8q2CbI=;
        b=Ccg1UoDA2BBG2YXrh5NVgwK8N6oXdB9PyC70c377WxaRIXuEmMTuuJCTGFnFWygsYA
         A4+TRL66ZEj6NfC94DRxkjJma4fvD210417+CCy5N/gYqhy7wyPEFn56XAaC214gz9z4
         LeDg71KP7yNdfmwp4GP3BRcFf7yzUxAzh4h9sh2fxKrsR9aqi7LHypu1iIJ6+a2GnSeh
         fLq7U/TtDKVxsiDwSEQ0xYNJ1oq0yR7/quvJXZ9R6+5t3L0ztSit9XdBs6WBB8wnHpL/
         ryICGh+lyW2IWXZnIeE5lxH9FH/sfouvB105Tzrsn8oYKgnueA1axkdBU23Bew0vAuD0
         TqqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790189; x=1799394989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRSw36xwb5rQlfC3BEdj+ATx4EgGwjJyUAcwU8q2CbI=;
        b=yzkuoRK7HnBygNIVInNpJdM2VXzqn15hj8mQb41RsBB7m7nGn6We/nL3/vFyBcjHh0
         7jdhcNeErLR71qf8GxHUxW9gmygfjqT9eSWMXJ/O1ARaPFy0D1902NqKL3/7mAiSG7Yg
         dXr2xcuPXs6ldeOjB2uIZg0sPpa9iUABwO+JN33i5wfBkSdk6phx9uN9fKP5DC80ZG+T
         ZZIVM1ns01URB3hxOYN72CYlSCBfraulDWadcWbzGzI9M4asQggX0Mj7M02E0k9WIPgv
         mXUCTEXz5/+Rd9UcaxgwRaJidc7UvTaUjohapqSqWCXDM4WY7qrLUOJ7j+Hxm8zFCPuz
         W8mg==
X-Forwarded-Encrypted: i=1; AL+hErHkAoxhrIdmLbhi0lCrosQAkS5r/Xr2KkBl44RHsaLNnrZrqIxEFEBrf9G9MJ9q50bgdDFNheCLDT3RcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUZ5ItVHFjavTOJgsYSfL03uDKU3VwNJiM2we00nYebW0LJfA8
	PMhybcPe7s5nM208jGbPFszAPdQ65+D6++JzpbOwCVIQN1fz1EXxUOb/
X-Gm-Gg: AZFdTZcDsswuY3ilvrlluACwIJuZdTb35YqJ68wll/cEr1EsnYfuilPolg/Efzx5Nun
	Z/k/00WQ0Ax9PwVxHnS2Ud/nsG2r1vQuobxGHS1N9dveq8iZ2UkOBp5rRIjCbaBzXoQblXKa9E8
	TQ86EIFQRdOt1LFJ/S84nBqU7yYYvRtbG4vN3WKuy3Iv8nObfY/9tkGyyvhGoZXOVehWwo2yOHK
	vNa0mGJ52GYZZXGV7+3qcQi5TLcAFAL9doDa0DvcDoZQMN/UD1ZDSwkSFQGNxRnNCKpt50T3HQ1
	z8iKALXFbqakzRHRiS+aIx9vHtJEmZGJToLt5EaODmnVNRFkZ4/kHbpYf7jo9mDDvGGMcPuMYit
	RRZYh2M9k88ewm9iqHqknpXPFg175/JhvY/1ma8Nezk66pfgGphbh5F9h4X0MS1PKvgOkpcU44n
	R4Q8UGC7gj98amMjOvcavBjJy2M5L/BfxwZvWvtQm/Gwh+yo7L0vYA4fCedN1VVtzxrbH1ZL0X8
	ZTj7nCG1fEoqnr2MvPZvWTG9WdYV3czfqYByorYYFZwSqP+TrZn/JinBLZFBj9An+u4PwSrbOic
	4aR9jPTnq9E+grDvAipXrFXvwmi7iEFD+p1ilCClvZak433CaOw=
X-Received: by 2002:a05:651c:1543:b0:3ae:6455:68e2 with SMTP id 38308e7fff4ca-3c24ebfcc9emr65355851fa.0.1798790189119;
        Thu, 31 Dec 2026 23:56:29 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:56:27 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH 2/2] drm/tegra: dpaux: stop probe on runtime resume failure
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.132-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.132-1-liu1298662399@gmail.com>
References: <20270101074555.132-1-liu1298662399@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tegra_dpaux_probe() ignores a failed runtime resume before it requests
the IRQ and configures AUX/I2C pads. A clock or reset setup failure can
therefore leave probe accessing a DPAUX controller whose resume did not
complete.

Use pm_runtime_resume_and_get() and return its error. Keep cleanup for
a failed resume separate from paths that acquired a PM reference.

AI helped review and draft the changes. QEMU/KUnit supplied a test clock
failure to resume and probe.

Fixes: 82b81b3ec1a7 ("drm/tegra: dpaux: Implement runtime PM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 DPAUX object and Tegra210 Smaug DTB; QEMU/KUnit test
clock failure through PM core. No Tegra board test.

diff --git a/drivers/gpu/drm/tegra/dpaux.c b/drivers/gpu/drm/tegra/dpaux.c
index 6050850ca9f2..ab6dd510bc35 100644
--- a/drivers/gpu/drm/tegra/dpaux.c
+++ b/drivers/gpu/drm/tegra/dpaux.c
@@ -510,14 +510,16 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dpaux);
 	pm_runtime_enable(&pdev->dev);
-	pm_runtime_get_sync(&pdev->dev);
+	err = pm_runtime_resume_and_get(&pdev->dev);
+	if (err < 0)
+		goto err_pm_disable;
 
 	err = devm_request_irq(dpaux->dev, dpaux->irq, tegra_dpaux_irq, 0,
 			       dev_name(dpaux->dev), dpaux);
 	if (err < 0) {
 		dev_err(dpaux->dev, "failed to request IRQ#%u: %d\n",
 			dpaux->irq, err);
-		goto err_pm_disable;
+		goto err_pm_put;
 	}
 
 	disable_irq(dpaux->irq);
@@ -537,7 +539,7 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 	 */
 	err = tegra_dpaux_pad_config(dpaux, DPAUX_PADCTL_FUNC_I2C);
 	if (err < 0)
-		goto err_pm_disable;
+		goto err_pm_put;
 
 #ifdef CONFIG_GENERIC_PINCONF
 	dpaux->desc.name = dev_name(&pdev->dev);
@@ -551,7 +553,7 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 	if (IS_ERR(dpaux->pinctrl)) {
 		dev_err(&pdev->dev, "failed to register pincontrol\n");
 		err = PTR_ERR(dpaux->pinctrl);
-		goto err_pm_disable;
+		goto err_pm_put;
 	}
 #endif
 	/* enable and clear all interrupts */
@@ -572,8 +574,9 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 
 	return 0;
 
-err_pm_disable:
+err_pm_put:
 	pm_runtime_put_sync(&pdev->dev);
+err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
 	return err;
 }

