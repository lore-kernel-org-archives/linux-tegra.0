Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272221;
	b=HopvYiTJceZrUpXqTz9FpD5obhi+skFcSGKcb/9/V3fTvmbXo8AAdzLSz8ZFuW5/gdg9
	 mcKOnf7udvWHmDVcm0lXvwddL3JGEJYvRIcHD+lYZ1ro7oM45SpVNsMXnJ/5PL8cU8NSB
	 bq3MgCLZHkUWfDQz7KdM1HhC9kP+OtqTlmPkzOIoVdFayiqL2WIgpIRZHlAaODcC+Cl67
	 BAfuPojRe4gUhkUGtfwVVJI7XTCsnVKvSKMN/qmHMrKBLcS8Lht7L59l/2RE0+8herDch
	 D2JHoTXWRP2UETKi1eD5gaUNz1YnC/SKynlEAjhp/v+jmEbbxojQJYDVqeb6kc3w0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bLcr2EGeunCT3flJMwjZ52SDRT3eSSTdhnWytWhvzh4=;
	b=n79onHvw2h+GZFB2W1bxKdrOcQSoTBKtYZVkESBXDLXt+tNuWbXpv2WZ20D9z+GaEB1V
	 +yhSbuJ5k6DznsDD6MnVsDUGS9Qxdyon4GCFDb+Xo9XTlPD9iLSCTVZ/rFpuzxL0IsVXE
	 UGzxtDvtJLWPO/ZYGGowLlmSj7z7KdnoHvhRYSZc1OvDHHMYOZNrnqZGsTMvjw0Ld+aUz
	 3ztGJndxx+jf0Xadr7FKAGDuF/wj/jekMTKpjGJV/rcmrpM5eqTOKdUangFLrKAtw6ibq
	 ZHWdBgBBlCymgdeHDjdaKd4aFUV54xvsDdV5id6uIqVR+awWXJudRuUNJECLABTBZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joF34vnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56A4606A31D;
	Mon, 14 Dec 2026 18:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joF34vnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E051F01564;
	Mon, 14 Dec 2026 18:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272221;
	bh=bLcr2EGeunCT3flJMwjZ52SDRT3eSSTdhnWytWhvzh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=joF34vnPtbG9eZXhFjP+Oa7A3kH51lom2rGAq2XefMiHFt8MwkISIEPOAAl9hbGeP
	 AzaVI6wVERhLC33vJ3PHfz5Zzu/A6dE0D0sN7Y3rOlU3K870oz7LHJcLWR2EWdh0aa
	 hwyyk7e9vb4ZrnVyAypDHYnvR4NXVq/4jC64WSSAKgQm81raK8z8fWuPYIs/Nn8oBT
	 zHQh7BXGQJ6M1GwDz+zv3SgOxukrROCK0AnmG+oqMCd0i1blTFeePoceKoW3lvANEk
	 O++XVkproFSaNbwOyh6o8fA7/Tm3gXw8nVHGYEg+X/OsnUIVukwVP8/qK8QCIdMgHE
	 AKpzaikup3Xww==
Date: Mon, 14 Dec 2026 18:16:54 +0000
From: Will Deacon <will@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Conor Dooley <conor@kernel.org>, mark.rutland@arm.com,
	lpieralisi@kernel.org, sudeep.holla@kernel.org, jic23@kernel.org,
	catalin.marinas@arm.com, andre.przywara@arm.com,
	aneesh.kumar@kernel.org, Souvik.Chakravarty@arm.com,
	treding@nvidia.com, jonathanh@nvidia.com, bence.csokas@arm.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v5 2/2] cache: add SMCCC-backed cache invalidate provider
Message-ID: <ayAylhX3Y6nUOp_b@willie-the-truck>
References: <20261021224557.1827361-1-smadhavan@nvidia.com>
 <20261021224557.1827361-3-smadhavan@nvidia.com>
 <20261029-feline-monastery-07bf67308136@spud>
 <3f6f1b81-a696-465d-9a6a-9531aca16a2c@nvidia.com>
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
In-Reply-To: <3f6f1b81-a696-465d-9a6a-9531aca16a2c@nvidia.com>

On Tue, Dec 08, 2026 at 11:36:50AM -0800, Srirangan Madhavan wrote:
> On 10/29/26 4:21 PM, Conor Dooley wrote:
> > I acked this on v3, but I don't see it here or a reason for why it
> > isn't. Ultimately, you're only harming yourself but still.
> > 
> > 
> > Unless the arm64 guys pipe up and expect me to take this,
> > Acked-by: Conor Dooley<conor.dooley@microchip.com>
> > because it's so tied to arm architectural stuff.
> > 
> > Cheers,
> > Conor.
> 
> Hi Conor,
> 
> I'm sorry about that, and apologies for the slow reply. I dropped the tags
> on patch 2 in v4 because moving it onto the SMCCC bus changed how the
> provider is discovered and probed. The v4 cover letter noted that, but it
> didn't name your ack and v5 didn't carry the note forward. Thanks for acking
> it again, I'll carry it from now on.
> 
> Will, Catalin: Conor would prefer this to go through arm64, since it is tied
> to the Arm SMCCC interface, and the SMCCC bus it uses came in through the
> arm64 tree. Would you be able to take both patches?
> Let me know which route is better and I'll follow.

I'm not taking this without an ack from the Arm side. I hate that this
spec exists, but if Arm want it implemented then they need to review the
code.

Will
