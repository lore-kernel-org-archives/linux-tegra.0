Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828314;
	b=1r1JDzvTd4423Q8smi1OXQoQNryjnsJv3ZLHnd49JMgoN7EWSbTzJ6WWMAIdy3DNC3L8
	 SqfYpAvkxt1AwU0EuTXqi4Mfq+KZ6VywuGYY0swdFhPK805w2NVdsR0Jmlp109Rtw0vEK
	 Wdne9cw2hwKDRjH7sC6rFvZeRrs6YO6iOMQvqd+QtzOaErmJ/iVMbTrsCZoOEY/x1oPdb
	 eTDUdnp3c7XF5K3g06eW6vyP9NS9rb0zg5p45gE4nVPEbZxsy5M9f2TEN3BhqmPPPZsqc
	 kX/X/9jXNPMrIfMWkZfQ1WgmccM1Xrl3nLkVpZk/bP7xZh/XwKL2iwq/wBNIxO+xTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
	b=jq3f9TQXRdQkDVyH4K0UCN5whCy/n+6FxmGuD/XYfvUf7hsoAjw9bM2wFghMzcDThfY6
	 Xe8PwLyKhWpYUjQJwCDlmJIe1PpTn4y/R0F3puul/g0Ey00c9rqfOT9djQm4CpsAcx1Bb
	 XYFR0kVD0inQ3sSTo1A6ZkyhNBecqCfHf5HHDXdGnEqIT84cvXCCRN+cET3kfWssxA06j
	 mmniKxxtfrAbJem8s7mDRDDBNtE+61/8vHyBrS1k2+plO4iEjRJvdX5Gd0MMgVYvfvT29
	 1GRGyVCRlF4F2g9JI3e/lbrIFpeaX4squxSlBLY/i/1UxHSYH35lmIyw32R0DLj7RcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QnVCEbIO;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1318E606A339
	for <linux-tegra@vger.kernel.org>; Wed,  9 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1318E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QnVCEbIO
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961bfe1a0so75914185a.3
        for <linux-tegra@vger.kernel.org>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=QnVCEbIOWbSq5rbPLavOVUh+5j8zWjIYwiHQoXeDcsirmS9rJ1xTEFlctX2ibpUbRd
         KmxAftBiSZXfTvDIQKm4zhV0jX0z4vvq6OfbwTzht1s1eUyAA4OO4vIdKDoUYw5vZNrH
         b+yqqPlPCfQ+vnw2dwFdHTQSiIHtbvB4vXdTiI6mPqksQRFAUZQQeYir1dCtbXWw5PgK
         6v30sChq5skQFaHSFy2pe3258qGeSF7K1MxkNmlTI6dc81IaPOXHpGVYn9mHr5ltRqLn
         1Z0k30ZmqRoDRmLAdl22UzvQML0q1cPh1nOTczAj1sJCOuZaTHujPjbLLpdn8eToNVic
         Kg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=OVOEJkifJ2oCC3sX0c8Y9RE7P3XVbmiPX62HUmX/hgFqeOsN7LVixl8n8/5Q38rre4
         Cf2Fp0VZAgbsp9HnwGbODqOuCtupziJ6+U7cEINvZehTupY6yVzCvocO+R78dtacI24m
         205VLgkMLOUWVYQb++PUkK31grXqVVbrRvMbH262a7q3RTcD0kZPbCNAayVAWyztCk7m
         peGyfeUPjHfT3gezDZlwvbbdMe94l65JFPUlAk+xrS3z5pgcAqiDdsP1j5DaIHJ9GKOn
         1SV23DDHtEGfkYBHWn2nlk3j0XdMqLpKJMeqvlz+2jlQtYVH5qEm7OssS8K9lO1X+S82
         kvLQ==
X-Forwarded-Encrypted: i=1; AL+hErEeRZ0/mHK0CCy/JFzQrYsp8U+VDYCf7H4SJXNNbBQyhzIqrfiSLS9K6GO9CfpvCuNnpSN3htwnGAyTYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tfao+sXqjJUovBz1wTDe2C85BO5Xda7IPoo1DpiVknx6c8+ve
	LX41U+HYDBRndrab1cZqsVHipvRB3m7ef1NJ11DRpPxKePu2SUSVJB2+epKxWBkQWcE=
X-Gm-Gg: AZFdTZfc4fB7/m+PBkxqNFjHk9Okvx815yCEMeHi/aDgdFpdoA9IuI9xRFPZgDOLmml
	yUbYjTA58a8b2oSY6KUdrKC7EYgNCDDpkXLXP9E1Bu8l1gPhm57R5Pt1KWYdZGYmVpmXeH6j8wS
	ScvuxhuMKVu7qfrZPAaGCaCNPt8+ucROtJywktANjmxVASwkPKFMMAXlPI9N6DmojrAKSXHLbVK
	0CcEAcaXQNe1hPnAowRdtBcC6XHn65PlzNFCGgSod5KgVHrgAifcpL02sUq/t2E8SOfYvuxKQok
	aTLoBqzYexp/STY7TikrYTmnx9klKS7pAQp2hkKTz0IChaMj+Qr3DAGN4JEG6xylzC8UmTZfxN3
	Qt1IcMJU8+smU7P/2AehioP+/PCXiASut0Nj1OTLNRx6rVvzJsqx3HB0dNBJrwourBmA2lyFmTs
	yH4g8QDvL0k49bdkDooml/X9/RS/VUq1Gihru8JQwAnXhIK6LOGbGx5dW9hB53Z1tekYX/ER8UT
	IifmBr7/AzmOFzeZhnN+G/hHfDgazcCyspwqPhBuybXAQH0hvXjTN+2iBygfb9gwVNbW0l13MJV
	lygeF+OONJH2mIpHR13s87Vis7TBBdAjm3AQ/rszj2NmInFoyNshNDyASwu417lDfXZ3MaqL+c0
	mdVUr3K63ZninZER6z4RpkDTlW7Jzyw==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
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
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason
