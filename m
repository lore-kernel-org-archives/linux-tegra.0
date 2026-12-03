Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313676;
	b=YK2C5TTGR/dA3VPxu9amet2IZpFIwc0JNl3uwzNYV53gTz7uCOCejfZv/HZdsfqzIaGV
	 uK01gCgv8Up7WA4C2ng1Lt3zj2MJ3YoHO/mKZu6ZATkFuMROb4yKPEd8ijOnh/VfU33op
	 1IOVBL63FvU4WqFFiPm8S2Dt9ensS4SawH69YvTjmxIhjtXlRGDJmQqRSg6IoYFwt2cSp
	 7kpRdFUvxPzbYBLUMGzORaGqMnlvmu5YfIgLNFZE5jnElfs3C7OoHnLl9/24eRpFgHgUV
	 YeNHQH2ZjcoDe+F6XTe4iZssWrrOF5rSq7Wj/XlDDb6MviWlnXCKkmi1zrVdN67swxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
	b=o70/mK0GefJs54BNAGkwG7ANDKkdVIJ3EOw+c4P8cznoKkJGmQwArEp54a5btJhZMvsY
	 qx0CCuVbQkp0pStJZvWhH1TtfHH8P6ln6FwEkKzA9DJP5SWsnH7KPYM/xDirB8tXhkWFr
	 qyjUhqgARJmVPMjOAKLLYRd1G8SvL/eSFnD2VwSa4Ni/NetdIlkQxVDTKALlZgSkSF6dn
	 snsFIrlkMzaS0C8QtyYOBRIxINaCr/aHCwrw3lloxO0jfgNJdt7ROjn/E3gGYYH7olTmb
	 Zw+C4Y8Fm+gUDqWNa+OcHTPjHLUCwnhRrOJc1AjD9EBF/8LumFdtxqZR0ELzI0C0LpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WNBC8fDM;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D51606A322
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WNBC8fDM
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-844a8bf7e25so10242a34.1
        for <linux-tegra@vger.kernel.org>; Thu, 03 Dec 2026 08:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313675; x=1796918475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
        b=WNBC8fDMWJmgMFJNy8TJQqCL0bQtufNwS4+y/FXVloyPyqjwGgZNG2P4LjeCm5nEKV
         9M3QCyRXy4Dy4Jx1tFX2JmRqffWsYAAtseYiCfKvZrwNUJjtIbhe9HzPTNc+awPNl9+x
         ATWq6QuES7cM1ByWt2W3+RjNMw0yPe2wkml5MX8+pzfe7CGBnTSwJxFhGEOI/jkYOLN4
         bp/wHgyqHXFMxD7NaBl7yKYnSlWI1TzavuT2fK/5N/28UB3EGY3Cs0RJX+2+QL3PT93C
         fhtsrbqrTzjy8PPbTaxl+puiqy+rHKTBHdoDlODdiPmXm9z6zC+dKP0+JzGBb4/FV6qj
         q5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313675; x=1796918475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
        b=e+BM2UZlUadkNFPqmIZk+UY/5mglSbNGUWk9quR2humJXc9duEBW3Dq3DOR7TWmzRg
         Akgm7F7gcnuxR80hdPTPKQ5ju7B+qpEUimYxqDhOvPcqIXCLxlZEm0EWYPWhIukMRj7E
         67bPFydx8Qk3htD7a+awoMxBppDrQgybMWwRWV1krCfgqDpCS131MuVniiehOAZA6ybT
         6Jd4tSHfO2kM+Rp2SOGBUI+1hssVznTn53bBp/TrZJiMyECSAILBUZAlLrQpeOpTTcNe
         Fu2n6OTi4alnl1VfFaC79i4vIcuPx2KEQbqK+NVbChkj52yPoSMBkkXmQfbq+r4TQnak
         aerA==
X-Forwarded-Encrypted: i=1; AL+hErHsj+jBP4ldGTJcoBDGgX0aebkShkOykVsVycYqwbq/Jh469puKXJ68gBbNzFgwgah4swPy7nVYW4TSaA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8j3V3Ag5nw2zQ352iHtl7xNxDUBR8DZWGFf0tcicGqmzBK1i+8
	KT4HtnjbK70Iqq8ZdIYAbaOJoODkC76mkngo1Lr/NfB8NRwNnCM/gft3G1T1LPdBfbk=
X-Gm-Gg: AZFdTZfK2fwOR5lIWJmKrwW3fMrqW2S8Gsap+E/UX19NjyDF2f6r1+FlmGgXXlkmSQs
	QzsN5JZ+HRC7AUKqNUI0Q3eKp96nh/sFhLwhwAUSw+FY7aV8alkhE2hp1e7bxailLnHI/S8ePSi
	3INsqDNHnC13sDjIJ4ua4vO3JeMBFrcKjZP0+l8u0Sk02etaUYD6TFIoNNL2XE2ausaodsNOvZ6
	n7Na9FqvmxCada6ACGcoKhUz20IyYz4SO6Ht+gxTLuO3vL+T0zo4SMEK1bdg2JyuVd+Z1ZkdZd3
	XTP7Jxe6Y2yazptBhvIOUTYUB/oxkvjGPBuodipS7yjEyPae4xLRUlwoH/efoBB4GTMJcMehZD2
	3OQtuCOlgzZCxXALByJLF11WQtAIxchXvbfKwra4vaD0e/outEqcGhq6g/tY7Kpvq2iRijpDkEM
	W2Ou6AOcd3mXVQFwiGUd9ljuqjuu5pISPjZKGWY3mGNbeCMMkE7Ou6Vka02UGz7dSaqnN7DYAhS
	OzIZkPq4oxS7PXWumTcKSUVTUosz2ZHchCPiq5XIoC6qps469ja5iChuhLWpeAYd0zRc5apAPeP
	OpTv
X-Received: by 2002:a05:6830:6814:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86315985934mr50025478a34.18.1796313675042;
        Thu, 03 Dec 2026 08:01:15 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm32223863a34.11.2026.12.03.08.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:01:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ9FB-00000006o79-0NqF;
	Thu, 03 Dec 2026 12:01:13 -0400
Date: Thu, 3 Dec 2026 12:01:13 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261203160113.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 08:25:43AM +0000, Tian, Kevin wrote:
> > From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> > Sent: Thursday, December 3, 2026 4:17 PM
> > 
> > "Tian, Kevin" <kevin.tian@intel.com> writes:
> > 
> > >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > >> Sent: Wednesday, November 25, 2026 4:11 PM
> > >>
> > >> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> > >> separate
> > >> request and response buffers. Each operation defines its request and
> > >> response formats, with response capacity checked before changing device
> > >> state.
> > >>
> > >> Look up the vDEVICE and check its supported_ops mask before
> > dispatching
> > >> an operation. Reject out-of-range operation numbers before testing the
> > >> corresponding bit. Backends set the mask during vdevice_init().
> > >>
> > >> This patch defines no operations. The default dispatch returns
> > >> -EOPNOTSUPP; later patches can add operations independently.
> > >>
> > >
> > > Given this is a tsm series, it'd be clearer to include related ops definition
> > > (e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
> > > leaving it to be dig out from your cca repo.
> > 
> > 
> > The conclusion was that the required set of operations is still unclear.
> > We initially had multiple operations to read or regenerate different
> > SPDM objects. After switching to an attestation-based interface, the CCA
> > series now has:
> > 
> > enum iommu_vdevice_ops {
> > 	IOMMU_VDEVICE_OP_SET_TDISP_STATE = 0,
> > 	IOMMU_VDEVICE_OP_GET_ATTESTATION_FD = 1,
> > };
> > 
> > This was not included in the series to keep the interface open until the
> > TDX and TIO implementations help finalize the operations list.
> > 
> 
> this series is in-progress so nothing can be considered ready. IMHO
> including it helps understand the overall picture. You can add a note
> that the actual definition is not finalized. 

We need to make a choice if SET_TDISP_STATE is an attestation op or a
viommu op.

Anyone have thoughts on that?

From a guest perspective I am thinking it will be an attestaion op
integrated into the standard SPDM workflow so guest and host have an
identical SPDM uAPI flow to accept a device.

Jason
