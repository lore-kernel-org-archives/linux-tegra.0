Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790178;
	b=n8jCLFdnrwhagxFUgbvZT4feeKb3CsZYFcMjxufOLKAaqKm2TPbd1jo774gQI/rP+rfC
	 PPgae/fUHjdOkNqHzfsMT/bMaFm/BDR4j4f9rquNA9o1buvCLnhrKSsVB5UMUt/aF76gd
	 GZPyBevbGvi263LfjiDYQ9CLkbbi0kke1rTW9jZg+QrRg6g61s9j08LxXN3juE506GYky
	 7EcWepzYvrBXsKbGwHm363/EotLQ+OQlaXKYAm2cg/ljykSBHyoxixLU1zCHUMheEoimw
	 QgyRVlktaG+8/5nTxEpbTqO7ZNUt0CXzZbsk6a8bhqTROrF2h912K0q5+tv4e0NqlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fbyTAsV5+oGs1zXeo8twlI52JEihtrJ4+fgAUd5hCJg=;
	b=xI9W46zSnMXv+DjjbIJQZZH1mZBL/R4Hb4X8YUSYSdnS41iJY2LhJ0Q02tGHeDoIxDdZ
	 MGSp19ucEgqNifBnpwi+LzvrJ5YLbMh30UuyEhbClCKPUlKc50e4ewkgO1ZyW3c4GaHTC
	 FdthuJ/C9qKXS2PND72yuKujz8VU9P/+har+qDQz28HzQk9ZZ3ATE1r3ik6Y7T9fTQ+XC
	 jWmh1jirENkbeujNdAyL+mUbq0ceooBWqCy5uEd1oGTZpgW7eTSnBadku/PqTPIeQb7JC
	 Fng7MYWUQOTYXyl8hGLdZ5+cyFhKnU2A2sHisDu0dQ/uLmY/vq3s54HNAiDRe+hbHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ru268bRG;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6489E606A31F
	for <linux-tegra@vger.kernel.org>; Fri,  1 Jan 2027 07:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6489E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ru268bRG
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c9deb9c5ccso34468451fa.2
        for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 23:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790176; x=1799394976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbyTAsV5+oGs1zXeo8twlI52JEihtrJ4+fgAUd5hCJg=;
        b=ru268bRGUEewLH6OMLenYeQFJA6bbgFQAkSuPxHHxA1uPxybVy3yACNrmCyXS1zAAJ
         F2b5LSZpoyk68/P4Seug7FfPeMZ4DLWF7t0TWNMn1VbEyjADRu8u4223NdVYfrS2I0ja
         XBRT6iKm52TbuXUIIH5rPAx6y7l/ME+KYgNz6rX2kmhHTzX2fpZabBqVzk4KPxjIobS9
         9urVejync7JHBQrfzpBM3Gs/Qg9mJSKIm363+ImjFMQ+toIwo5dKa8eoz0YJPgbFGihr
         e5m39OeOtj6wEGi0s5m0nQeaTgpmyGwT9J2Lxde4TzGTwnoYzJykXEX5ZjuLj7/M4H8C
         IaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790176; x=1799394976;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fbyTAsV5+oGs1zXeo8twlI52JEihtrJ4+fgAUd5hCJg=;
        b=iill2OKtOtin9Mmk7NYDkR+En8y99E8kMErgBXcj2WlKIsYNqHOyro5/VJZYUHWrCf
         3AuumRWm/gzWD/2WjfHlUB18w3ySuhOH/cAarx/75OuhuSptQmoi2+8Xqx1Wr7EktFFC
         50BGCADN39gVxIn8g9zOJVCECCu2vpjrpD+f0nUW40vxx0dYqIyivTS9iIbfDDiEvYRk
         sDBF/TNDaWpyLXdu2p5PXOgLjT9kLxrmAklG/bbbo4KZc88G0S+Ux88fplfKzuwJRZoe
         O9/WCM8KJgzKCVa/un3yYLYrr2UcXNoEtMlAgfmv9zWWr8ROBQrtN8SAV1TgCeLQlS9x
         PWSQ==
X-Forwarded-Encrypted: i=1; AL+hErFifSwOU53K2gUNYjVKXjoZQkUbNRKEWfbNfN4/6qXeg7CJRcjzJBQCGYlYun4Bs67FOIM40yTw+KIwpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG62ZLqW1mASJIpqh6fpzOZ8K4BBaItvLhVm+iK/CABR+KRHYDl
	eOXPDboRN570k9LEbo3fH5n7lRbiHsF4iBz2Too2qRtfn+7fwW7USimx
X-Gm-Gg: AZFdTZcXNZ+TLxejYl/dLpCX4i2c9mPoFHE+dx7p8peCygyln4wpjnTb6rIuCJnDpCg
	rhc0VYk03xt296VbIsbaLukdiuu4i0haKSser+xi2W+3zAXK0j0hN8VU2qoDC7Zc3io67XLIrto
	YdRHxwMvSI38GhfhsYzgVaxHfnDXfkIttLxHxo9abcRUwytXfXInOj186gb+m2ZhrGJyCVjhZoQ
	d39VHT7zVFPJSEwx6xPN2XwwfViSKkXpoDEynq4KrwSbcgtNNDiV65dUOTmGq6klONiq2dfHk+x
	JArZzWZ4VV78XRnieE/kxkFK1whCmY/HrSVZHBLA1cC2a/HpIndnv5q1I8g0xJhkfYtJHt+MmpR
	AfQRD2TlwK9P+93FYQy2OGsT3+TpCNnG+6nsIvnoLeFL3LXK+LpHwPgSKjmiDWwxEOfd8fl3dDY
	YKuTFzqMdQZcTJXSjRsMtc+PBurxLDPcPJhYGWn8n6SrjymCTd0hpvZpojW5aUjAxmxSAWn0Euo
	GP+cprZZ1GIJA9edcIgdMFiW2KQRs9ERFLUskXrvyHtgoSk0Qd0u8Wb0c+RgGSEh49FZHON1x68
	Nr7IHdEb9wL4HUEa+I1nk8Gbohl8Klxaob2gjid6+4dBnVY0T6M=
X-Received: by 2002:a05:6512:39d1:b0:5c5:c74d:5d37 with SMTP id 2adb3069b0e04-5c5c74d5dadmr4647321e87.62.1798790176389;
        Thu, 31 Dec 2026 23:56:16 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:56:15 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH 1/2] drm/tegra: dpaux: publish AUX after bus population
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.132-2-liu1298662399@gmail.com>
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

tegra_dpaux_probe() links the DPAUX object before populating its AUX
bus. If population fails, probe leaves the entry linked; managed
cleanup then frees the object. A later drm_dp_aux_find_by_of_node()
can traverse the stale entry.

The lookup returns an AUX pointer without keeping the DPAUX allocation
alive. Publishing it during population also lets another probe obtain
the pointer before DPAUX probe has succeeded.

Add the entry only after AUX population succeeds. Failed probes never
publish the object; successful probes retain the existing remove path.

AI helped review and draft the changes. QEMU/KUnit injected
AUX-population failure and success, and checked lookup visibility during
and after population.

Fixes: 8913e1aea4b3 ("drm/tegra: dpaux: Populate AUX bus")
Cc: stable@vger.kernel.org
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 DPAUX object and Tegra124 Nyan Big DTB; QEMU/KUnit
checked failure and success with injected population results. No Tegra
board test or live concurrent probe was performed.

diff --git a/drivers/gpu/drm/tegra/dpaux.c b/drivers/gpu/drm/tegra/dpaux.c
index a61d153312f9..6050850ca9f2 100644
--- a/drivers/gpu/drm/tegra/dpaux.c
+++ b/drivers/gpu/drm/tegra/dpaux.c
@@ -560,16 +560,16 @@ static int tegra_dpaux_probe(struct platform_device *pdev)
 	tegra_dpaux_writel(dpaux, value, DPAUX_INTR_EN_AUX);
 	tegra_dpaux_writel(dpaux, value, DPAUX_INTR_AUX);
 
-	mutex_lock(&dpaux_lock);
-	list_add_tail(&dpaux->list, &dpaux_list);
-	mutex_unlock(&dpaux_lock);
-
 	err = devm_of_dp_aux_populate_ep_devices(&dpaux->aux);
 	if (err < 0) {
 		dev_err(dpaux->dev, "failed to populate AUX bus: %d\n", err);
 		goto err_pm_disable;
 	}
 
+	mutex_lock(&dpaux_lock);
+	list_add_tail(&dpaux->list, &dpaux_list);
+	mutex_unlock(&dpaux_lock);
+
 	return 0;
 
 err_pm_disable:

