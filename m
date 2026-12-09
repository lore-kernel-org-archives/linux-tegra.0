Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815118;
	b=lp1r0jK3xRJDYXKo/V0V2N5q1BXMLQ0BQwdwyz5jspJejKW1X7phjsR8VOqnqmmCFurf
	 I4GDSJ1yyd76aavlNRG4U5hlsoBIQjGnNu1aLKXIENYnzDB5tpE0wEeKu7eM75QSXUZS7
	 cT2je2CLCodQ5nN3V3O3N8lyZA9YD5bDaZtTPiRbWN+y7zcXqkrIraWxUoFRzBiHHPNUy
	 JlFmoHm5eF59H2S62H1tTfzDliCU5YgS/lC4n5Z7Tz9v1sRRxqb8TeFtbvNt1kUVpw2tz
	 mX6geo7FEGhtaeExR0gexHhXjo1o1L9oknBxkzfjDP6mqy157iOpkypKe/VTp3BiXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
	b=x4DzdZLxmcU7OQqNgQqe+GlWnl392A6R0ZS0Qj3h43OB9m923aqR3yOzE/ry7mc3PxxT
	 0Jml9Hea0B6pizfuBIgm+438/ZDbGWK0CTUVUMstSLP6uAOkJy/fsIs84tfdc1ZDQvBqg
	 v5Y5GJFY7S+3J1Rgd4iD32GDv6YSTPCJZ3XSUuHzai8x3L3mb5PeELRFhjBhrHIsQff9f
	 3ZpYCXHE1/3OOnY09ew3WJx5ocDCK1xyI999HHYmDajWFre5WEInpR7AVkSw8dtdIu01Q
	 /BBF2xdoJynn1CE1FQtWiff27LGOpBPUC4o3wHNA3EZt+wI2EliKquOOPVg4iB+7rtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPO291di;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A036D606A32D
	for <linux-tegra@vger.kernel.org>; Wed,  9 Dec 2026 11:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A036D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPO291di
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWfe3721520
	for <linux-tegra@vger.kernel.org>; Wed, 9 Dec 2026 11:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQl
	I9TP1+7Q=; b=ImS0hR7j3NhBDdlDJvWkfHWtX0rirBEx6SSVWjLOt0tt3jRYypQ
	GLCtTLglddHHEBpeTndBJ0khzT4yLTpFg4AV3f6nU1RzIKN+w64S9b0uVlK+PjMz
	vy2CHnhPlYbK/9hxr++nTaPccyBmxgS6mV9650hZDeaCs95C7qMsZPX8N4qcSji+
	fQeTlBuJgEmCfpP4IXeSfYFUZtlYqgxltdxp9EfCBQ5vvokaDvWwY6GpyNH7x6ne
	SG0HQWBARqbwuD7Be/UAPq84Ab2s8KovAEsRfXSmN5WqlW77ejTFygvtxrotYZjy
	XjB6E1hJKI1UrlvV1db+mAbKPuG6DKVmINg==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf233uv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-tegra@vger.kernel.org>; Wed, 09 Dec 2026 11:18:36 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4eb0b989f0eso979597b6e.0
        for <linux-tegra@vger.kernel.org>; Wed, 09 Dec 2026 03:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815116; x=1797419916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=kPO291dit2bSxMaKEr7B+CaJu6CJiWbM+ckIQPpbsUFWhA/w9cFwY8ytvH+5znZjrm
         nbZFL1zDGUKhEYrP5iMsd6dLwg4N4ktD9SFxsMCstdxakgGKndvJE3KcRWBZIlJJnDaZ
         o1PyHY2js9yYNEF8nxgfl4dR9n6gl3fskU85qVsY3OgI6bhdJNyq9sYNqruQJv6ZpVIl
         iBBza8EDWfJAQGmPk3GR9DYh9erajxIXG00/BLSQ46eQLFZDcdpiRes1Nac+RwDIDFNt
         donJVV4wzd9cGF4N7m1Do6wn+oxRCXITyxT9HgIfIOZ0HtV2t4v5Q7y5v6HGwynHUzWD
         k0zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815116; x=1797419916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=u5YkyhyhWOy+89hmFyvjPFUTaUonEcwxi4J7PKYHyR2oOCrdu5I2LU5/YbxIeUdI9u
         +cHaRNBVuWMGd2sevFlzR04XAPZ8Wwk/Y+F2KraSUKTGdYPOY9QWJRcbC4p2WPJ8OjiX
         5JbyAYDvCAipQ2L1IGEBtsUvG1tt0xqHAKY2+qYuCNLQvDxxMrm8EITh8hALI5p9V9Uw
         67fPTP+UsLGSkN1oS5+1z9db1zK5acVnmXdLFSaSR11e0t3HzrdMMGv6KDVPi9blh6tq
         iNHcfh5zhBP/7rnjwC6nyqRr31v6lW/UsJ3wH28BBJ6QHX0wuPiB9YZxzfbY+vuQv15R
         IUTg==
X-Forwarded-Encrypted: i=1; AL+hErGuRr9Xlt23y8GgrUlNa81BkDt5ARmjrwPi8jC2X5qE5Vw0M8MqIEqdk2lNToPxFldXqcmn+61h459lsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9T1scQ+vmAC2eB0HVCQBWQytVwSonxc6s9TwASBCLgpwqcVyij
	IdgL+4pgVfEGBrIsLkCva81DkZg8COWNr/cFWjsP2VfhtQxjsGwSBNrV7AycQPxZs5VeJdrIXqM
	iDsnoHnx6LsQuVLZT/B18XiCg5+caAEG+er8t9ApF1HWq/+a/eHdcRSbpqM5LM7N0Tg==
X-Gm-Gg: AZFdTZduKJKHVa9QBjM82VNjvVjFL4md+VvxCAZSC7ggDQCewtJwsov7xyD02+tXWey
	NrbTqGF55a4vDyUw4HpUzAEbrzuEcybcIQQqZc6hclm5XEKjJXQLDPQspedp9V6pap9/Fj6MP9j
	skanWKHLxIYsnAgwoBmgG5YiKQ7q9n7Wx/Kb4PY98m9LpqN05lDbBdUzkeIsfPTwtIzH4cYGktG
	EBV4wope6CHkY1qqvi8rlxsZ+nznKmntDLm1tUViAxp1J+3xFVH8s98ersHTxwasWJlvBf3JljF
	SN39daYvCPOGOlhUyRMVEdsBAENoRjHjKe2HcGMNheXzQNWcWZBdAT8/LWiOIowvvQXzVQRlM8z
	EltktUvz7ZGQt68ZGsVLAK0p9tAgWZ7m6ujZIhYRbKPrWkYLufOq/gdx/MqWfb5eXI+HwM3PxM8
	67q1RsZn7CIfxFkJunxuSh4yZXRNldcEVm/4OBmA==
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309196b6e.14.1796815115853;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309180b6e.14.1796815115462;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm1368324b6e.13.2026.12.09.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: thierry.reding@kernel.org, will@kernel.org, joro@8bytes.org,
        robin.clark@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: vdumpa@nvidia.com, robin.murphy@arm.com, m.szyprowski@samsung.com,
        sibi.sankar@oss.qualcomm.com, linux-tegra@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Wed,  9 Dec 2026 03:18:24 -0800
Message-Id: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: 8rEDed8lTl2suNnouFvYOmvuKQYmEdSZ
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b19390c cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=MvQxESXISQyttu3FnhAA:9 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: 8rEDed8lTl2suNnouFvYOmvuKQYmEdSZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX/1YVTB3twzIL
 2y6swurG81FBPYWLq+l4NQTa3aQSBvNF8gy+BwMnMz6mHmlQSqDHFdrEEyeghduQoZt8b8nluBB
 jIpvZeTddRjxIVUgPTqHA63k5KUpLvdU4WR2eH1MYr1Duh4T793J87moECHSBE6Pv3581V1g183
 VehAunw7X3EDbdOKuq8NoehCaglCsguGbR5+KSoMK8ZHxHCzkZjjZBbylM2Iv8Rpnuyysm6TToG
 +h/AYviK8X4MARev786lKWWcuVMXyRCjGUMGVdIPWQeFNaGVkTzokWNqLd5aDw+XsDFY4Vbu63u
 4wfo6xjzsMl14u+BGc0W9//vUU3nEM/+cn5yRgTXgG2d7MNxMRj68jxJzqRa+zMZHgEQkhZX8kk
 UUGQerNwFdKqkpXdJtFBO1GovFWzBg2n5AjBHYQ97LwfnGN6WpjIL3hIvTNmv+2PDTl4/gv3Egw
 G3dXxuUw3xnN6bTVPCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX9SIHz5zBAMdr
 Cn7n8J+UZhR97/nt1COdI4qbbNuA1lK9cvgV4gDfECwIaG2ErheCuTaRmQn0qGPtDGCO8Rg9Qkb
 FxHkE8hEldO3dzyW3k9f8iP1Y44Ky1E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1011 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041

arm_smmu_impl_init() implementations grow the arm_smmu_device that the
core driver allocated with devm_kzalloc() into a larger private
structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
krealloc() semantics only preserve the old contents, the added bytes
are not cleared unless __GFP_ZERO is passed.

For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
and stall_enabled uninitialised. bypass_quirk is only ever set, never
cleared, so stale slab contents can enable the S2CR bypass quirk on a
SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
Garbage in stall_enabled can set CFCFG on arbitrary context banks.
Whether it triggers depends on the slab contents and size class slack,
and init_on_alloc=1 hides it.

Pass __GFP_ZERO so the new part of the structure starts zeroed. Do the
same for the NVIDIA implementation, which follows the same pattern.

Fixes: af9da91493e5 ("iommu/arm-smmu: Use new devm_krealloc()")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c | 3 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
index 2fce4f6d4e1b..818807e46cf1 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
@@ -310,7 +310,8 @@ struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu)
 	struct platform_device *pdev = to_platform_device(dev);
 	unsigned int i;
 
-	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu), GFP_KERNEL);
+	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu),
+				    GFP_KERNEL | __GFP_ZERO);
 	if (!nvidia_smmu)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..a369d0a1578a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -685,7 +685,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 		return ERR_PTR(dev_err_probe(smmu->dev, -EPROBE_DEFER,
 			"qcom_scm not ready\n"));
 
-	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu), GFP_KERNEL);
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
 	if (!qsmmu)
 		return ERR_PTR(-ENOMEM);
 
-- 
2.34.1

