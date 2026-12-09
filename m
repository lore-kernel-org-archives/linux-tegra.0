Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830096;
	b=N75rT+P8Ow93sOHMdzcIIfBW1hPqm4Nfxo8Ln8wClxWj8jq7WIwlV7d+sZhE80fOy3I+
	 /jvTZO9B0ZZSwwJRcJnNONxPU+fnFgv0rrRORb9UWD798aj+hwcWdtf4HJtBAwH+hJzkD
	 FLJSTtHalNZ2NsxZSKJiOYM7erk1IymoOahmoyol+5l3yBLePAgGqHkf7AZakgLD56OeU
	 X90lNxCelyh3OB7ktvLH14zBiHKbQuYxBr/FCfgDWKVj7mL/3mD47taV+TY9ZUKnfblsc
	 0MKhrXz0Zz5XPyNreoC8pwXSj/B8NfDdDFeWliDyYLHRH2fqlmlWZ2xLcmiulDcglag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
	b=kOdUJ4TQbsnDgkBQwFcvECtOMHA+naptDovCvZ/nIIWpuHIOtxZNAisyuObtPAfbJH7q
	 JoMqt33aMDMu+JG5vemteQHZnCnCfG3gW0wPW6wgmwwHwEIJBhH5S/5KQjqcJ5/xeQTMh
	 ruQOLyisKzLYfV+kd+sgMKJywHI4aOh9TPGL+qLRoaTa41/q3nESiHJA/B9DMvwXN/ED7
	 eZci1RmICxb1I05Jfcoi9VyLq6hFwUUWVyCTVKwm4mqNtEuEgHeZZvO7kYAK0/LvVP42d
	 kIiC/yzEk95FFqQnji995Akj079xAjcHVbHqehnj5JeA7HD+B14RYoLA0A3Wh2UhuaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=odlTYRLU;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72232606A68E
	for <linux-tegra@vger.kernel.org>; Wed,  9 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72232606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=odlTYRLU
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961d90b79so87663785a.3
        for <linux-tegra@vger.kernel.org>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=odlTYRLUT+OyYZHdt3BpwTIz5qFExB23sDa6JrB4wTs7hYBKj01PI5TwsyRQ8dP4/y
         OL6pkcsvhyNhKcurZO5Y/GfJr4Kg+rU4hHA13aqc+hKdEGA3aqEI7iDCHbRtaG9otZhA
         u4jsZAMCl99VmmIfvhbeCui+OOTNCBqyJoJQnWA38HfwhtHaBWq6zH9Q6Y+6CAWr7n2B
         in3UNPKbRFQg7XChQbBqwwwxfGLFm3F2yQZb24S8vJtie4Kg51ZwHiwKTQXqPPoBceTz
         i2wWW2newHoXYUyp6HhmPygCFVTqT6CI1rGCmJXdpElQy5Ujcq4Taqr4sSLa9kENNUap
         Hh4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=nG7r7FoJs5+2XZ/aOKfoQZ9oqnMb0Z1BBYxi8GjQVHng3NcBMvUePgt3UhPz46AjbA
         BKBXCPORlSSz/PMoWHgQO9KqpBPknjM3MYZwLkcN2m14uXinQbAxT5kFbilUV3dylypw
         YxAAVOq9KXtMt34JtqUyzlDsKcsG1k5PbQCWGtfm9I5P+X/G2iHNKsTjGQVo1/U4jKgH
         SuOMJh62AWd5fUfm8tC7sSgtUbksLy0hCU057SCwUwSJ+exKdWyHubhivLypFAtNc/cg
         Bh4BTX+PLTg9754/cjH1tJIAYAoe0RmymU6whBop15f5PfklqreFowI4DHu3HQMJTTbl
         iB5Q==
X-Forwarded-Encrypted: i=1; AL+hErF2JRn6ErFtK4qFyZKg9mBSVqzdAEWiiq1IHrLBuLR3Kon6+zopUHSYIvnbBoS5pWOkXuWaxnYV8c2TFw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z40BAkGCLXBLb+5oU1wBmN7jSc29WusBaipDhIhwjLQE8wfZa
	bsQHEl6XdoY1urYDEoccPX2AJQs7C53Atj6PggFuGa9TA9AiBtJVUBBv7fjq2T4rzy0=
X-Gm-Gg: AZFdTZeBhzvSm7WLvJUzDSFojktZhMp1yZSOMqvukbM3zWcA79TcYhuUffLc0i+8mcm
	SseMJrOfdMVDrTFvqt9E/xOkQgv9ZKSLbtxLFyoIk5RxQs7kWDWrCgh2XuWID7p137TgphBouLv
	J3oa2wqk7lGZ7q1zyNe19boCyF2NEDgtiK94UWexTyyLxdnv8V5izUANSHBQvZBeYtnRMeVg2Fi
	rkEIFnFa4ARibRzaGxtvANc7NdPXNCMYPFr5SaYS6D9iY3nfchINsZQDg14l5vJ4pa8mQH1yqzd
	/MQU1PmIY/skwBaMD/MOSq3gvT6XhHtzKzrVTBWh+Q+CR6lJ6oazxs+DfqI/+YxbEWmqiKdeAFY
	kAFA8tjnnGBIMar8WHbFjzNZSRpjd0/fA5XerIJTcKVGp3oZ8tQsoXNwHvBqCCNNmmL6HAbdIW9
	ns+JFV1l8n3xTG8872YPB19Ue/318wFiwcTVbLUvlaMSWWQb3cL6rCalolcIDIJ/q2xm3tcEPHe
	e2GfuBj4bOeIGBTU+WhsRI9IJNIXbUkJD4G5CVTQJ6jbaI+3SAZda9Mz/BliyFqaEN7FQfNMvJi
	iX1MweFeJzcQDiNo6t/LIb6yYAy7ZAISHNzE8mGk04+jHYX9SogjlW8IYbrJoEeiwIJGE4dWZtk
	3G9MQFNjy
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason
