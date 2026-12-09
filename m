Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829899;
	b=43cf55LaEYUUlDpbh3Ey8Vl2goW35231EUrq6RxGqLo52hdAkaQVjarChfOI6sK9HHl8
	 F/cOjkejkK3Qn0Q0R4SGGC4JlDtJn83JqBUrdGimCOuWlQd1Z8HvRk0ZtQy3Cj8kYT0RJ
	 cLGyEP59vfXUwthJVDwyK3YH5G+E0OQn25z1/3H4gfwuPRdKm6Ek/fQlegV5AZP48Te68
	 k2akL/YtX4pAgi3eJtYCsQZIwf9QSAfdMv6HgJuCSP6+p25maH+Tp4SdQFBAeNLDZPTb4
	 hbbiyyMCic+zqOn51oVGtdbKf4aLHXZXgU6w6T1wkqlSewgasJx75+ee81cQ9iXzCpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
	b=v+295ByS3cRxQNQ/DfmHXvYEbkJsGr1HEaHkM2zCyh739+QzZpwczqfbhnTs2fE1hCTn
	 IVj9lCE2s5p8qOH01gFTde9v8n/ANCQ4PGioDoKS5bISMNgrU8Ys4FHZXNzS5SL5Qtqo3
	 f9tH02xSLanChLz///aDBBoWaHZsKLEURQpX/2M2CnaJZzYI33uGQ0XiQPhx9ffKWAiJP
	 j/lOCsYy5ILlIgcWEIaxxjksHeiERmFxEy0P5Mt6dgX1V/oXf6ml0/xfzBsQ4/7if0LtD
	 s5UycBONGrML15QcFCWJvWIAgMFIMjb7b+UBRcdgPU2LKWrdfOKc2XeFHkevrTVVZwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d36FMA4C;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C82F606A6B0
	for <linux-tegra@vger.kernel.org>; Wed,  9 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C82F606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d36FMA4C
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9495f083657so121747585a.0
        for <linux-tegra@vger.kernel.org>; Wed, 09 Dec 2026 07:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=d36FMA4CYx6vPiFHgtjYPXZgYtb8C2UMPvJnS2l1zI15A8JqHb1OJvRKaebEKP8mm/
         A2+psixNaetvxiHd0a5PIqNA64LZNH0cwjr2Avep3Q+M9XW+5oi6T+Rfw+ZaRJlh+CXK
         L/cmj6UwjvjdYcDl0oCJvuUqUtfxeIAXutCEX6VxVFgESPE1EbXKh7nRPVQJnSlV+ezR
         V9eljM7Q1pjQ3U4G3nW0W8GNkxj/FZbFk+E6b6UuwV76siApRjFZk6a9qhnpAhnnAFat
         fvbh+uxhte2ZwGlBK4layEzvFJjJ24UW5+JYnFYzGF5vjddJ7tjFdf2rAEm0BhXrlp31
         QHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=tYwXpAVjkhITJbjSqNr5hBh5qxYEJpOoYYUdUWVmooQLGWCov5fuVb6hBeQXgRr/Ar
         SwlnKFH8YMjAp0fQJFzGx3XnoHeUIwqReo92vIHRWmDki9ueIPHOsy4W0y8bocsjITuT
         kULujxaqRq/c92fCwtZbzRfWwuj8nSc6gZw+a2XglkRiPYg/IEjXnOqonyXoW6o7Nx+6
         rMqMu5SZzLITwu+yRqe7bAxAwRgiI8LwsM+9t4/g3Io3Ez4UUD0QY0+WCFCbfSY4q/gg
         OK00KJQen98P/mjUEuKZihDPBQUCJKuhlJ19j++kErrMhuaV5ovHagubUXMLC+QBUoca
         8H4A==
X-Forwarded-Encrypted: i=1; AL+hErEoL9Vt01YV1Q4hmMYBas/CJ+oZLA9S8YjevUvFoqzqN6B8yCWC6ApKa+dJGimMlTbZocgsoxGNHsg4cw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/X1B/2nleKG8OOuNci92pYQorIlBJ3iRJARg+TPmUCCICe3PUI
	varTExEy0VD+OSUW6GmYFn6XjoFfeHzeFBE740HTm32T9UW5rRZ7dlvqFUh/hhDmY+o=
X-Gm-Gg: AZFdTZc0lygGTZkZ/eQNKCFjhoJLW4KIjf1YT+j581bPLo/4SUWjx2p53j9JZuTE9Co
	WQ16HSjScrwI9xwyK64Gvgxm6dd9BJy3Wyg3SKxyCSbCC3s+FLn/fhfYgrolHqmyqv5WQ6RxsHe
	tknU+UJUh2gDQwiKNiNeirdBuT4SxsDpF45+CJ+G3ZIfCXkJUcChd5x6NnzhNc0H0sK6i85PhqG
	DNqSGdNDDXnMHpG2XCMUHKAXM21wTxlA9kHUGZrA1TX4D5d5RkyD7ssfi9RPUH0Iz7ShL7yOP56
	GOIUPN4LRQ9u9bNnMmPvlH0ik9pOkYgiXAN/oEB2IGdOvYtNtJxIcpv2dpZm1UlbEJI3Fb68UXX
	w7p2xJQe/aQ8CsAjSfmHm23seoIFwiE9EI5qfr0NsJxXRNonfH/ODA3ey8tgyr96ELl95GwgHj1
	5Oe1nllSp4rN6ATDAJVnS8eiF5GR0YrKgAACntTz/t3j+SbLwztMQ5fDGibzGv+5aQnBS0FYbhm
	nQvQbV5xN8132d19gLOAFmTTWg0Oj1txnrmjCgrCRqF5R3SJxtx/YoQIMtG0KV6iCZs5VECa0ng
	UE6zsIq4XDcekbfnQs4Rd3efBrB2SonXTumdmv+HXhdSK+YufZoQa4T+ue0x+kEfJ5eYN7gA69U
	trTqXfjxX
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason
