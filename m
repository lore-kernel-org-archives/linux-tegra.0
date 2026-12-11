Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010414;
	b=Wor9Tly0edPqZSGRv5XasasS5m/tHiRPN4NQINOWMqA+mZmvv30v7ZozncTSdMVLzWl/
	 yW4Et77rR7rBtkU46UoSlubwDDHf+gGXAC4EyeUmf7Zt+zQXFXgckENq/MXOdYFgU1V2P
	 8+APYrJnndJSB85TSkdDBebXzyahpSmEi2yr3bMjwuS0ynq0GLVukFVwNnpwzyELX1ckh
	 C3lXFCPWrOLtbctyeUZ+L2mmRCMjOMBy4OEd/bNKiOY00SD/FmFH9WNYsxrdG69EWHwEM
	 oOqZt7ULVcA9mS7cobIMNs3Pdi1x+CtqMcZ9PAtkEScUFZkVhw4MYLS/9JqWEh9JhiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
	b=eDMJnYSa73Y6yN0t+zPLraxWZsCSh4yOBhmlKaOeJq8yYfnJ1uekmm/AFHGtnl2UXOFc
	 oPBdb6SeHUaOUuAYf8ITkj1rz5o79cq2I69OR6NcdqO1J/7u1DS4uwZ2Rd3VMeE4AUW6k
	 +pC2AkIurDDMWlMwh6ylcYBbVfXuEs/YQtektKpU5JKOwKbQ+cf14Bt0Y4kk+aay8ox2a
	 dM4nAHR+5TUDziAtHVisOaJPOlV9JKqKSLl0FojLPfgwp0354yphsEQNB6XWlnkLuWz4g
	 c2Vt9zJc3foLCPinnefzN+rx3swlFXotHEkP5lYDbYnFT6gn8yZerPG183vUV616fVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZpOC3gz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7AC606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZpOC3gz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuHWg3463205
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 17:33:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=; b=fqMriXwILKsn5XBH
	yL06duT2MKdBPpkSsRXaj1oEqm7rb9sFFNuNWbe1VUS1U9th02s5Z0tOwIDu43M8
	XXpi4EGXwgJs7P4toobz6i0oODpZGA30fM2xbOQePf3zx7CvqdijvB2th3cGHdbn
	S2rrEQys7WQlbeOW8VhoiJJyArG0x8SS4ip3WfstvpC5MxNz6iEdH64B9C76uw7t
	mjX8KWnYcZikOrzHZ8GQ8U3BdbftUsNff6aTEP0QalfK33XvrciXCV6iT3smAUEV
	IC+becVLrzPY98cIPMiFmH3GdBaB8FpeIQCtKKWo/UUp3rVVHLGIdv/K0tsiL2t7
	RHO8Iw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbbmt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 17:33:32 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so713902c88.0
        for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797010412; x=1797615212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=BZpOC3gzqlLOO3lg9ke3IJWrWD4EDShWgPzetVfmidjoL2dNr9roERbN/5/P2oeuCQ
         B0l+/r4wyXkSbBieENOH+fb4Th4UVfCM/KAOo6hb5vRoYxc0w7E77+P1SyCnNTb62nCl
         +x4D8y11uoLiuVwnfMUeWqyXoE3QIeYvdos2yWHxN5CIipzDkZGwaP/qFbgyEoSoCCPO
         dZ36yNuCPgE+A9Ey11TeP3q3mNqWgE/vMldDc+nzC9l2TheDf2oQ96B6+7PGfRrh45qs
         m5OolBS1HDDWTOl4/PF93t/BIBWod3+gTGoAGbseOEHrhp7BljarYBGIbPOSfBG1iybF
         0o/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010412; x=1797615212;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=nCz1YVteBMMAyVFgyLoNrwC/FMj8tD+NCbQ9EVCCQYj7tTl5xnIUkOz9NXQ0ZeTqPv
         OZ+lLqRROgq4KblBw9JcPvl3nFrG103uiAMtieotkill+9oxydkcf+SArNHi+bgcPoj7
         8ivcoewwC919s/eyvmrODd16mBV14WWzgB/jdzV5xzND/+l3c0kpJxLRTUGuCGbZK61+
         YZ6OTmAS1UyZTj7pZj5zQ3qDxbhK4cq9VAALwGmorTvelXricvVQTsKALXuKyjko09+B
         st4AsLlEK5bsQ4YEphJuStjWYNXjiuAP6Oskq6W3EAMFjASI/WmKA1MZQVKmZJWGHwqG
         DDvw==
X-Forwarded-Encrypted: i=1; AL+hErFI/OgcoEd6XpfONr7AQZeX1Y9WX4yRpV1NrL9UEgELKq7i3tNlydvUEBao5kmldVgNkCz/wDDxb/3gnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wNGic5fNd8YbkTrVy2zy1EQtGwHhSiK/qRRhRBUJjwHs566In
	ppmlfqE/OzCymAdxOfZg2YXodtle2XrWbhKy0sN1Y4+rUXh+s+bj8QjHpz2r9L91Xc+IO4dvgEw
	DDpNoQG1WNvfw0CQWKxbmm6u156IUUI9IPHsZmtSpLJQb366GQdr3s1lttUFnYSWEGA==
X-Gm-Gg: AZFdTZe0KNcfa7uUiJ/L9t4E0ApS+Ywx29URiGB1eEXYijIhopBORykYdrLc+HDqMwl
	RNT7IHUCLtwj5ODtq+2rmVaVjLo5+3Pn4jdfVhBdM2a4BtzYHVHw2RreKohw7KQg1Wo4Eh6TlrJ
	Kg2ccFI6bncG8ubDx0EDG4LVKVuC2DIY52dE1YanZtTzTf8dkZQ+ihavHvtqeKUgmBBRGTR50oS
	GkUG+yt2n6M6th/rUgdCdzhg3oUoXF/IPfZmF+8xkA1Ax8uJxSURT3Vb7LSpvT0NvWXcBwT4teL
	KukpvNYHRysicBXxTJLY+mIQP/tMynqeZULumK7bHgrp6sgTkxGg3DIMcbZWFDANfS4dohmHNda
	PvTA7urm5OpzunhLdkMlt+DjNo/GYc0Mauo3gnOPDFO4FtpgJmXrHO0l47csH/meODTUjyseZAQ
	==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737198c88.27.1797010412092;
        Fri, 11 Dec 2026 09:33:32 -0800 (PST)
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737164c88.27.1797010411565;
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm6839356c88.14.2026.12.11.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:27 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Message-ID: <20261211093327.0000346f@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-11-aneesh.kumar@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX7aOov6X8+gBQ
 Aj6MnZU5PoUCV3d7uBlBG7IadL2M9QtRH0HlsU5TELnl1AvxJtOhUAMEzreLsOjXzoaVuRoSMdE
 SOivGhC06/7PVOZqnrKvKn6U2i/vKtc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX25CESdpNP+2k
 XurNenjj5N+gglhqANr36A78MDkp5dvQl9FdZ1mNPqzO2y6JS9mfz8/uv0x1v6iGuPaR+yDcJTs
 HH2B2f9lSROjDJb2k29u78QVU+K8FZPVrXL1dPTTcvneI8xGPezx+AptBK1zu5P2HHOYG3dMQFZ
 GcDsi0mf04iD1Xuexjz7O9i5I/NPTPrCB1BavQFsuuvQ+L91ipWm1QLI8Y1suugqaZ6wYe7x1Wd
 VwVDYWZJxinwz+S3N8a8Oi8Ve71WrB+kbAevWcAiu6FAsWT3nAXd+4KV0ABIrOtlcg8m42mWVFo
 NIGbwrtlQ+6a6qkfq+6sSRyIYgiZj12GGhnacQCaNnxMTe7dSniYFTeS3UH5iy7p34g0c9sbx/b
 4PagAGZdjl3fRhIggyZE6vK1OuDLs1a1Yyz8PGoP7l76mApzhyocwpnLLaVe6KEUojPNNtNyXMr
 qRw19jU+IRBY6m8aqMw==
X-Proofpoint-ORIG-GUID: 2ZJmnO0_e48-hONQ2qZw0U1MYsZS9fbt
X-Proofpoint-GUID: 2ZJmnO0_e48-hONQ2qZw0U1MYsZS9fbt
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c33ec cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=FjBJzdB_s8kSv88HrT0A:9 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110069


> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>  	return 0;
>  }
>  
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);

Trivial: Perhaps use guards in here.  Limited gain but at least
consistent with the get().

> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
