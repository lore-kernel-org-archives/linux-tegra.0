Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118086;
	b=vxpFY1SgukqK0LxnOvOeFfWlCeSFkmyQowJrxFggMAlvnYk3IXQyC2GAKtheP/02HTAw
	 qJZIg860PhP6qVr+QUWdsq9q/tqmxBBTiwaZh3ihL3PjU4oJtdqNlsiTQXXJ9hyGQbzKt
	 GCAD0LupwruVVG40jfYGPsF75cHywVUkeuy5EkycVfbLI/t98bOa3sHxRXAicEIfsFZ5F
	 57uZnEIKBsMAfgO6rkrxOJxUEQu+6TtWCUYdAOavrh9NQ04azu7HbMNJmFKUNCpJx3lRG
	 /xj02Zq50eyeUTk5XKl3tSFSerOjfaAQh90P6Z09LsU8aMEtZgQnSUTnOaludckt2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5mv2A1FEnPC//d4fD/dw1tAMNAJvQfumUmOe+agm8iw=;
	b=giMoQXWTefDBhHUF7l9/ozKmqQQVVWf+JutB9/Qn2bMl6tcJPz9A+rxeDRhx4x1AJzpu
	 jDn76KFaTQGcecoVRJ+VPbGGCb6n3LthbmJvCMB7hKyUjlY7Paz/GYAd6SqgdHoYdt8Uw
	 vmjtXTkL5Jy3R7rzpuztQksJTSSPuFbvmfwFilSjfPLLDeWCXjdkmawmcJYIuYKyTyNvs
	 MzNMMW8028/tXAe2CQZY3ZiINevS8WWBBLIBAlXTCrMIloGGlRDg/bYSAjvLJG5821fL+
	 1aXPMNtHuxM5DC5QSRkwd/qNv8MPk7n/iNSFDCWmORliv+vVKekNoM7hnLhCAGIdpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufdBr1Te;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D996606A320
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 09:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D996606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufdBr1Te
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3ac4ac65bso900175f8f.2
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 01:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118084; x=1796722884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5mv2A1FEnPC//d4fD/dw1tAMNAJvQfumUmOe+agm8iw=;
        b=ufdBr1Tefl0MO/o3OLXmmCDIQ2qTXAM/fyUIHhYr9l+g4YrwfdeLVlKGelXdxoM+mU
         Ktzx5RUrvbxICkD64rh6Cbfgzhqmg+VxSol9BNvY/oprCee8hxTIpzKoM9PEff64SZK2
         ozx22bBx2p3EFqurkPpyh1SaaY5XBF1IIXfubOKYgZwq52rZJmu9nI8IaqlSa9pd76bw
         1gAsZGhFYy3L3u2Nc9Yu2EF+js7wkfWOxV2NyMXU7sm2RoZ0tz0INEtN/Zl+3PieHO5u
         h1lZmAAeYCAgXTe57bHR6rMVM9TTMQpBv4b2vQBfpYsAZSSh8oyDIRwd+tEOoZPF1BMt
         TaOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118084; x=1796722884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mv2A1FEnPC//d4fD/dw1tAMNAJvQfumUmOe+agm8iw=;
        b=FcxmdMzf2VjBeWPTRTP+IS2ttRFof2Y4dZRMiPPhr9GQNy2HxqAL60Vogsqm1qSJRb
         TVLdmnlMnwbEG8TnpsksN+9Q0tBP4f/geF+HJ5jaML09tGvbtEJkRBsOziE3ZjdVGcvL
         AJMOpbPrmKEP/pv5pjkZRe2EXMGrBa6Ix9VwbNpVKQuxKgYGfJZtnqaZL0azq1o7+8NK
         2BNsh8VdpAfCLU6Vc96XQ/nXc496RYok+7P0/ZwtI1jfHYumCPfPk69bQMgOqpkbClHq
         UwKavGO40TDZJEuIcAnw4n7dmYEGSUiI39zMvCSbSnGiGyk0wIyiheaMo379amvjAXIR
         SnxQ==
X-Forwarded-Encrypted: i=1; AL+hErFg9r/MQbrBbBKyjee74VsLorucPuUue7sR5qaA4TCxfDLbKI8BOOJrAdxbDGh3y8IQC+s21yhY1tvT6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z95Wsd33Av0Yt0DbsZY+LshSp3J2uoANkK8sta4fmL9soarLS2r
	jq9SobHboMs6O9DfLD1mWh8kS7vj2saSl1mI+Cxae+/brEmVBu+7CaW+eICCCRdH
X-Gm-Gg: AZFdTZdAurkip91JaPy58xjsEDDSD8adQs5vXesT3dTKHcpMa6LSsEcq4QnCrMVe5Ad
	4IlGO37NlY9NxUAfdmjmc6SM3TXNy1COjTMPYigkv/kkNjk+SEuSKi/nkTosFAuhhxWBqlP4Wn5
	2XiZv+CMmBJlfCPiK7R/HMKPmntxG14la73pA37HQiSKeaKDdeSag6XhDsp7twDmx2ljoUOnvXL
	PL2QTfuXsUQzSOAZ3TJt7zXWr9utw6h+rZBwTxSuDiruJOoEvTe/xnzEdMsB7SNY+aKuZUVMNNy
	70jDCx1IbU4edA7SAMfZfyQ5rDkftG8bkTWrJinPnyMhqG3Pr70jHGVBdGnLQY5+asAvuixO0JU
	1gwo9a6oYe3BDOsSiARrLVFRDXk9GgQmvmK0eRIk9tKt2y7ShSUsyPUIjZBu6UT6hYgBm8SDedG
	fJIDLBAry94vbb0Czi+U+YJqveDinVco9wtLxRuJHzTU7Zpwg+5l06c+sPZzNlc0pnb5kOhfDih
	DMmhbL6c0HxkN+Iz6dpEwQ8pyRd3Av3FSN8ilSGhKnVHEkUxuV7EAhRISTx1mDVnsljj37sym+5
	jVMY7cCbKaTNmty/xxjIGewrx9Zux9NCmrMTtPyU3aUU7pyznOfiwOO4+ILr2U5GFI1X7U+lpM4
	oP2Eiy27VuYdh6HQo6wM=
X-Received: by 2002:a05:600c:154c:b0:4ad:5ec2:d3b3 with SMTP id 5b1f17b1804b1-4bb887f43d8mr701669965e9.1.1796118084432;
        Tue, 01 Dec 2026 01:41:24 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1063939155e9.12.2026.12.01.01.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:41:24 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Dipen Patel <dipenp@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	timestamp@lists.linux.dev (open list:HTE SUBSYSTEM),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT)
Subject: [PATCH] hte: tegra194-test: Prevent free_irq() on failed request_irq()
Date: Tue,  1 Dec 2026 10:39:34 +0100
Message-ID: <20261201093935.8607-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When request_irq() fails in tegra_hte_test_probe(), the error path jumps
to the free_irq label and calls free_irq() on the IRQ whose request just
failed.

Skip free_irq() when the request fails.

Fixes: 9a75a7cd03c9 ("hte: Add Tegra HTE test driver")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/hte/hte-tegra194-test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194-test.c b/drivers/hte/hte-tegra194-test.c
index cca33868fb03..36865fe9342b 100644
--- a/drivers/hte/hte-tegra194-test.c
+++ b/drivers/hte/hte-tegra194-test.c
@@ -148,7 +148,7 @@ static int tegra_hte_test_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to acquire IRQ\n");
 		ret = -ENXIO;
-		goto free_irq;
+		goto free_gpio_in;
 	}
 
 	cnt = of_hte_req_count(hte.pdev);
-- 
2.53.0

