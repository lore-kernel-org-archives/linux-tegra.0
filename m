Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021055;
	b=1fBi+JgNhfA74grn0k8F1AF6jgkvzAga5urjJkGS0l3kNPxePD63/1RkMG/jYAA+oAMl
	 SjJd5qW4DEMfgt5xddE9OtR4iqTzvRSasEuRgpWx0lImjHFcCankiiHW8f1HkV9s+80+P
	 WEmcP89cAPa/lgh7BwmqlEoP0UnYldxox8YoHQAN98Wrm94yIHdGk4BWDTgeirJucuzfF
	 16vrIwDAAXZBnzzp071Z9SNbAgwSk/4U1h5ktpr0G1WPgZAIyCnl1YQzSb4r3V5FTdrei
	 Tq0pCHG1BNc4TlieTtuk8ZFeIac4HAm8gsNp8XF+PtwUEin3cUZ4m+NF17r23X138pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49Hn6LlorGTzHdlAB2G5zinwNDSC99sOqriIY9aGgWI=;
	b=UfBClFXR0jqVQDZJ2IUO+K1rfcRNhSShEvNhwZZ4vhndNUBdoujO6YqOspvy9p55HYsy
	 SeYH7sggQSPo4u8/L1ftXoPHWpATffSa+27tYNVdE4QViBmSWTzqpn4UHxmEyMc+OBbUQ
	 qiIHFdS8+o8EB4+PgmA9Dt//UDuZyfLe4ykEWeaIOV8YmPYNXZ34L+eQjlY6tC3bOObD2
	 87rUvrFL/cVuUREW4Wi+KhMmUv/mu+OO5JwmkLoOmbiqRVoLrDB4gUAF6XsbtSfNsQpCo
	 94NN/Pudo2Y9B+nVkwyJrA84aeh6DBmfnUqbaAbP6uEBJS4fFw3B1ioY5z2NQ1a46zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CbUPTqAw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W56MEW/k";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E29D606A337
	for <linux-tegra@vger.kernel.org>; Wed, 23 Dec 2026 10:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E29D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CbUPTqAw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W56MEW/k
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pO4u1864402
	for <linux-tegra@vger.kernel.org>; Wed, 23 Dec 2026 10:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=49Hn6LlorGTzHdlAB2G5zi
	nwNDSC99sOqriIY9aGgWI=; b=CbUPTqAwyMhR10LerAnBnN+Nd7rXkporAuy3ok
	+ZZkvNHpYfPjkC0SJCMA2sGH9heBKlyY2Feeg9L/LfsCgCOU7vH0IQtXyroeZhHq
	Gdr7dM/46NonScHs4ZyCLffczSmt/z0o26mZTRhrjTw0Yngr1mpkAHuJMiIArxal
	sjH8qbVhQqBz3/WfZxIGjO23FwzZXbdsAkgCxbzwzhqRnft08Bja3aZImMj6G9OR
	nKtZA9A01yVMD78kS02h8mh0+XxGtyNzVlIzD7SagOA90YCFrH3FwXmsSy3muILB
	y6OjsMXXuIOAqt0K8duyUrgmAARruf8Cs7qF1vl45jGananw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgah6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-tegra@vger.kernel.org>; Wed, 23 Dec 2026 10:17:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7720c6979so23064685ad.3
        for <linux-tegra@vger.kernel.org>; Wed, 23 Dec 2026 02:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798021052; x=1798625852; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=49Hn6LlorGTzHdlAB2G5zinwNDSC99sOqriIY9aGgWI=;
        b=W56MEW/kh9tQ2uEJuk5xAUi43Li7GGTuuIppE618LxkZA4eh5sPgRZHDQzrbcN4x++
         wvDzRRwgLX+viC5OOssxMMjvtUAQgOy5bz5yHKd1W3eOMGh8+AaGy2Y9S44rXd1LtYOR
         HJVnTnHY12xczxomjnffAVNu/eze4rqeU4i6aCEIoJPMhIekwH41cMuw4ZzZqsTGvWnt
         aIWqWhRdXU94U/3fwkxKfscFFHkwxnIh1pKXsaL1ItFuWUNAKQpybOvu3IW6jW+XLXrp
         1wrRl9Fz7YQoBUHC2QVSq6ywYK7btgJfF34dGRxxudtQpWNMNH4dtVIb6O7ewb2nbJvP
         qZ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021052; x=1798625852;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=49Hn6LlorGTzHdlAB2G5zinwNDSC99sOqriIY9aGgWI=;
        b=bds2kLmW9qc5PrEDvLLx/KevfLKax4ogoLkbodFSG1ZH5AkY3IVfDz10uNRbOjIbi2
         E8r3dw4r5GyGEdTM1uT2/mM7D68hvJwj5oT44iUzSeaGNk51hylYdl9rxf+0xb/E9aqm
         cLt8N13UAN7v1aJ+lZy4cBWfqeXYceheHOTRIqh4dAA3NCmKAkJD+bT9ERd3xjthn8Fx
         BKcXOu7r18A45SDU1fPOsXLwJHWcRkXynjgEHUpfnrULOpVQ4gGAu+d8Uu4inCzOd033
         C/I69z6RHC+mNICP6DiJwMiuW2ESZYqON96rTq8+URmuvoqibqhFfOibQb8hEygixVr+
         eB5Q==
X-Forwarded-Encrypted: i=1; AL+hErFN2PwOQE6uW/E0hgHBxgcBY+aNaBVeadKqkft6GsiUcsYuMkCsaCDyAZbg4EIjd1EwW0XgeoL2tIKfGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJxk+99ShL/JLGa/7weuJileF0pt6UA+AITvBPCL75cifSlGaE
	nGxeie0PmYlmWDoKk2GrvGvbvY1a8n9rvCbrAePvUPfITAXOZ1CaSxhqdBzCLSxsD4suwesyGCC
	ZbTVXSiN4SyrpTOOZrvV4EmiA+Bko3ZtL1hoxS38AgS6/o0/yZuVESZGB6Al/bmLjLw==
X-Gm-Gg: AZFdTZevTu2ifAWTgzQ9dSEv7x2R+d6VqkSsVlXhwUjavFKkaY+nYodjv28qxxeTSGK
	dHwZTdOehliYc8uwVjFMbs3T7heRYsH7/bTlzpbv/uNODuS39PXp+AwL5s9WlkLXQuaD1I7VlSh
	773V93dfMXLBar+9vDM8SCDt6JB4xUaAaWRKlDzdMqG4HH/KQjaFyoVryqEUI8QfMZDk6MoUwNA
	e7QpHIvL6gWV5PVn2JYZubOkC6csc3VzUeuaAocsvsJIUG0E77RTAyBEYKvc6GKs5IfwURiDsRg
	PzKSvzg2SjKz0Ac361quqb5Wxz+p8HWIKD1DaEQGivBHYBCivt4oalxBXS+TpZowKUjTvTi1b0Y
	Xe5CrXvJsvTxkKCwdp6Se0y+T2l46lTGe87vGR3Pw2Ob4GGlIrNWQMxd+f9ckyg7kJWo0+Pp6IQ
	dvciZbJhMZplIarpZAGA==
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id d9443c01a7336-2f772127770mr50402105ad.27.1798021052016;
        Wed, 23 Dec 2026 02:17:32 -0800 (PST)
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id d9443c01a7336-2f772127770mr50401735ad.27.1798021051471;
        Wed, 23 Dec 2026 02:17:31 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm57609945ad.8.2026.12.23.02.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:17:30 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 15:46:38 +0530
Subject: [PATCH] iommu/iova: Remove the iova_pfn() helper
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
Message-Id: <20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIafK2sC/y2OWwqDMBBFtyL5bsREq0ZK6T6KhETHNsVnRkNB3
 Huj9mfgwL33zEoQrAEkRbASC86gGXoP7BKQ6q36F1BTeyY84injnFML3eBAmsEpOTa9fEM7gqX
 XTCcsEZluhCC+PFpozPcYfpYn46I/UM372j9hYVq8cT5jpANEdRiL4HYIGY+oqmtv67pF2v0fp
 C6njNYiSvJUZLHO4seAGE6LaisfC/25k3Lbfry+WgfbAAAA
X-Change-ID: 20261222-remove_iova_pfn_helper-57b41497bf99
To: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
        Oded Gabbay <ogabbay@kernel.org>,
        Thierry Reding <thierry.reding@kernel.org>,
        Mikko Perttunen <mperttunen@nvidia.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Antti Laakso <antti.laakso@linux.intel.com>,
        "Sapre, Sarang" <sarang.sapre@intel.com>,
        Divyamani Tripathi <divyamani.tripathi@intel.com>,
        Manik Bajpai <manik.bajpai@intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
        iommu@lists.linux.dev, linux-media@vger.kernel.org,
        linux-staging@lists.linux.dev,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021043; l=7984;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=P9JIwcVYi4mnT4FQsfSqS3QCfWC47a2V+wZfsn/rqBk=;
 b=RSaiaX3jTwb/n/s8BnX//p6tZbOKiW/HK2V37K8XHpENirStltx+QGWJRcp3KIwbzBdw22cKe
 fRyPLteo2cABPdw3/DKk2RTB4ow5ttGQJRuQbk/SrYc4yBAN0speM8K
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-ORIG-GUID: PRZ6K0fZtQhBqicAAWI8UNkRtD9FmWaO
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b9fbd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GIdl7w8FEr79e0GhiDgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: PRZ6K0fZtQhBqicAAWI8UNkRtD9FmWaO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzOCBTYWx0ZWRfXxPrThAcVaA/M
 aHQfkW4QBGJpUZJUrBvceV8xurUey4nVSA7dtkzvAmz4NSQzj0U2xY2O5bABVwILmmNy0QMCbtn
 1BDGZHceS0Cxp4wcNgEYjVs7gROOhK0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzOCBTYWx0ZWRfX78RTbxAxez8j
 Ks7MEJsexmAphfCeWi0fJe5T/IlWYjSpQZGPpj007vPRw+Y3MqP2/eejrQ7NDdBm6UxuyzU58xc
 l8R4UE6ob4LI1VIR8ey5Y7Fk5CN1nwR7x5Oe+FEGbfJwZwZ+crmN1R4kQUxc758TnM4pOfLdQCZ
 XKZoKxO3XckweQT+dyfGoMrFWFrA+qXgBn0mYkJyk4xK4ZZXP1bg5GbbZfX4IxSSRZcZJicO2Xc
 LJXxSohNOaSa8oshvdrkcf/pkBthHRI2PrHbzmsyp5Or5QVnVU45z5WtR/qypOd0PtxS8gGrhNQ
 pYjQpdTHEXmIh0pPzhuH10iuCcSJFQ37D4Adi+d+SJftmV/6FXuaa09Q2GpqqJ5KB/z90cot7bQ
 vbC3qz2nOK6BKwRDUnoT19RB93Nm0bMAYWdus++wiw3qUgDku3GWmHThyWaj/tQ9py3DjGvJzCD
 uXwvzNEuqpE39FOGnSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230038

iova_pfn() shifts an I/O virtual address to get a pfn. On the CPU side,
a pfn is the shifted physical address, so using the same term for a
shifted virtual address is misleading.

Remove iova_pfn() and shift the IOVA directly in the callers.
No functional change.

Suggested-by: Will Deacon <will@kernel.org>
Link: https://lore.kernel.org/all/axLKody1BAlHudmx@willie-the-truck/
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
This patch depends on the patch below:
https://lore.kernel.org/all/20261120-add_iommu_ranges-v8-1-d90486973b73@oss.qualcomm.com

That dependency patch had minor conflict with latest linux-next ToT. It might
need a manual rebase before applying this patch.
---
 drivers/accel/amdxdna/amdxdna_iommu.c    |  4 ++--
 drivers/gpu/drm/tegra/drm.c              |  2 +-
 drivers/gpu/host1x/cdma.c                |  2 +-
 drivers/gpu/host1x/job.c                 |  2 +-
 drivers/iommu/dma-iommu.c                | 10 +++++-----
 drivers/media/pci/intel/ipu6/ipu6-dma.c  |  4 ++--
 drivers/staging/media/ipu3/ipu3-dmamap.c |  2 +-
 drivers/staging/media/ipu7/ipu7-dma.c    |  4 ++--
 include/linux/iova.h                     |  5 -----
 9 files changed, 15 insertions(+), 20 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_iommu.c b/drivers/accel/amdxdna/amdxdna_iommu.c
index 4f245b969eef1..659f5424afb82 100644
--- a/drivers/accel/amdxdna/amdxdna_iommu.c
+++ b/drivers/accel/amdxdna/amdxdna_iommu.c
@@ -108,7 +108,7 @@ void amdxdna_dma_unmap_bo(struct amdxdna_dev *xdna, struct amdxdna_gem_obj *abo)
 	if (amdxdna_iova_on(xdna)) {
 		size = iova_align(&xdna->iovad, abo->mem.size);
 		iommu_unmap(xdna->domain, abo->mem.dma_addr, size);
-		free_iova(&xdna->iovad, iova_pfn(&xdna->iovad, abo->mem.dma_addr));
+		free_iova(&xdna->iovad, abo->mem.dma_addr >> iova_shift(&xdna->iovad));
 	}
 	abo->mem.dma_addr = AMDXDNA_INVALID_ADDR;
 }
@@ -150,7 +150,7 @@ void amdxdna_iommu_free(struct amdxdna_dev *xdna, size_t size,
 			void *cpu_addr, dma_addr_t dma_addr)
 {
 	iommu_unmap(xdna->domain, dma_addr, iova_align(&xdna->iovad, size));
-	free_iova(&xdna->iovad, iova_pfn(&xdna->iovad, dma_addr));
+	free_iova(&xdna->iovad, dma_addr >> iova_shift(&xdna->iovad));
 	free_pages((unsigned long)cpu_addr, get_order(size));
 }
 
diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
index 9fdb9e70eb0ae..c3ab1d57bb782 100644
--- a/drivers/gpu/drm/tegra/drm.c
+++ b/drivers/gpu/drm/tegra/drm.c
@@ -1080,7 +1080,7 @@ void tegra_drm_free(struct tegra_drm *tegra, size_t size, void *virt,
 	if (tegra->domain) {
 		iommu_unmap(tegra->domain, dma, size);
 		free_iova(&tegra->carveout.domain,
-			  iova_pfn(&tegra->carveout.domain, dma));
+			  dma >> iova_shift(&tegra->carveout.domain));
 	}
 
 	free_pages((unsigned long)virt, get_order(size));
diff --git a/drivers/gpu/host1x/cdma.c b/drivers/gpu/host1x/cdma.c
index f6d3db2c8c395..b98bff1a41ed3 100644
--- a/drivers/gpu/host1x/cdma.c
+++ b/drivers/gpu/host1x/cdma.c
@@ -56,7 +56,7 @@ static void host1x_pushbuffer_destroy(struct push_buffer *pb)
 
 	if (host1x->domain) {
 		iommu_unmap(host1x->domain, pb->dma, pb->alloc_size);
-		free_iova(&host1x->iova, iova_pfn(&host1x->iova, pb->dma));
+		free_iova(&host1x->iova, pb->dma >> iova_shift(&host1x->iova));
 	}
 
 	dma_free_wc(host1x->dev, pb->alloc_size, pb->mapped, pb->phys);
diff --git a/drivers/gpu/host1x/job.c b/drivers/gpu/host1x/job.c
index 71411bc344bbc..832894f1ac00d 100644
--- a/drivers/gpu/host1x/job.c
+++ b/drivers/gpu/host1x/job.c
@@ -663,7 +663,7 @@ void host1x_job_unpin(struct host1x_job *job)
 
 		if (!job->enable_firewall && map->size && host->domain) {
 			iommu_unmap(host->domain, job->addr_phys[i], map->size);
-			free_iova(&host->iova, iova_pfn(&host->iova, job->addr_phys[i]));
+			free_iova(&host->iova, job->addr_phys[i] >> iova_shift(&host->iova));
 		}
 
 		host1x_bo_unpin(map);
diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af5371202362..e41be820ab823 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -819,12 +819,12 @@ static void iommu_dma_free_iova(struct iommu_domain *domain, dma_addr_t iova,
 	if (domain->cookie_type == IOMMU_COOKIE_DMA_MSI)
 		domain->msi_cookie->msi_iova -= size;
 	else if (gather && gather->queued)
-		queue_iova(domain->iova_cookie, iova_pfn(iovad, iova),
-				size >> iova_shift(iovad),
-				&gather->freelist);
+		queue_iova(domain->iova_cookie, iova >> iova_shift(iovad),
+			   size >> iova_shift(iovad),
+			   &gather->freelist);
 	else
-		free_iova_fast(iovad, iova_pfn(iovad, iova),
-				size >> iova_shift(iovad));
+		free_iova_fast(iovad, iova >> iova_shift(iovad),
+			       size >> iova_shift(iovad));
 }
 
 static void __iommu_dma_unmap(struct device *dev, dma_addr_t dma_addr,
diff --git a/drivers/media/pci/intel/ipu6/ipu6-dma.c b/drivers/media/pci/intel/ipu6/ipu6-dma.c
index e45fd5e10f186..16077a1b05f85 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-dma.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-dma.c
@@ -384,8 +384,8 @@ static struct iova *ipu7_get_fw_code_region(struct ipu6_bus_device *sys)
 	struct ipu6_mmu *mmu = sys->mmu;
 	unsigned long lo, hi;
 
-	lo = iova_pfn(&mmu->dmap->iovad, IPU7_FW_CODE_REGION_START);
-	hi = iova_pfn(&mmu->dmap->iovad, IPU7_FW_CODE_REGION_END) - 1U;
+	lo = IPU7_FW_CODE_REGION_START >> iova_shift(&mmu->dmap->iovad);
+	hi = (IPU7_FW_CODE_REGION_END >> iova_shift(&mmu->dmap->iovad)) - 1U;
 
 	return reserve_iova(&mmu->dmap->iovad, lo, hi);
 }
diff --git a/drivers/staging/media/ipu3/ipu3-dmamap.c b/drivers/staging/media/ipu3/ipu3-dmamap.c
index ef208a059ef6b..2b649a6436606 100644
--- a/drivers/staging/media/ipu3/ipu3-dmamap.c
+++ b/drivers/staging/media/ipu3/ipu3-dmamap.c
@@ -153,7 +153,7 @@ void imgu_dmamap_unmap(struct imgu_device *imgu, struct imgu_css_map *map)
 	struct iova *iova;
 
 	iova = find_iova(&imgu->iova_domain,
-			 iova_pfn(&imgu->iova_domain, map->daddr));
+			 map->daddr >> iova_shift(&imgu->iova_domain));
 	if (WARN_ON(!iova))
 		return;
 
diff --git a/drivers/staging/media/ipu7/ipu7-dma.c b/drivers/staging/media/ipu7/ipu7-dma.c
index 9a356ae3b95a5..1824a1667a87d 100644
--- a/drivers/staging/media/ipu7/ipu7-dma.c
+++ b/drivers/staging/media/ipu7/ipu7-dma.c
@@ -404,8 +404,8 @@ int ipu7_dma_map_sg(struct ipu7_bus_device *sys, struct scatterlist *sglist,
 		 */
 		unsigned long lo, hi;
 
-		lo = iova_pfn(&mmu->dmap->iovad, IPU_FW_CODE_REGION_START);
-		hi = iova_pfn(&mmu->dmap->iovad, IPU_FW_CODE_REGION_END) - 1U;
+		lo = IPU_FW_CODE_REGION_START >> iova_shift(&mmu->dmap->iovad);
+		hi = (IPU_FW_CODE_REGION_END >> iova_shift(&mmu->dmap->iovad)) - 1U;
 		iova = reserve_iova(&mmu->dmap->iovad, lo, hi);
 		if (!iova) {
 			dev_err(dev, "Reserve iova[%lx:%lx] failed.\n", lo, hi);
diff --git a/include/linux/iova.h b/include/linux/iova.h
index d2c4fd923efab..c06531b7213f2 100644
--- a/include/linux/iova.h
+++ b/include/linux/iova.h
@@ -75,11 +75,6 @@ static inline dma_addr_t iova_dma_addr(struct iova_domain *iovad, struct iova *i
 	return (dma_addr_t)iova->pfn_lo << iova_shift(iovad);
 }
 
-static inline unsigned long iova_pfn(struct iova_domain *iovad, dma_addr_t iova)
-{
-	return iova >> iova_shift(iovad);
-}
-
 #if IS_REACHABLE(CONFIG_IOMMU_IOVA)
 int iova_cache_get(void);
 void iova_cache_put(void);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-remove_iova_pfn_helper-57b41497bf99
prerequisite-message-id: <20261120-add_iommu_ranges-v8-1-d90486973b73@oss.qualcomm.com>
prerequisite-patch-id: 99bdcac6ebf8b12961e5288bad65e7cd62888f91
prerequisite-patch-id: 5ea5af6f15d0c88dab1b192d74ef4cd938e69227
prerequisite-patch-id: 792dd9c2022019b38a169cb1e6ab84d87316b833
prerequisite-patch-id: cda71b749bf72bc68adae87d8a34bbbb9aecc5f7

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

