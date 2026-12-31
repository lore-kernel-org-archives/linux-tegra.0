Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735348;
	b=4siCypN7g8tNvGtEjwhAYZxlogjGPPbv9rVBA7neEZrrNh7YCsMLCqsg46zBKUqNE5J2
	 kxxR+8m6d968uxOjPTM+XvPtn9ohtKVc3Jwm/Bk4ckxqiPVgKJZRWc8XrraAbJZwsr0tx
	 IFveZlLbDAiYd9WKYx6mrC6vSXjw4vwb6KnOEQTheINBNnOhA8YAONaRrhSNh/MW2kVSI
	 djL1QPP2H3Na/YVCDzAUbWSQFlYK9IxgxzkIa8nWIpDT9Z2TKzIu+v6YgGqAWJ0klQKoP
	 Kn0eIPOBJRW9NIw541Yb/loXVjOOPi3oQxs13yYmDSdt+lgpwhxn6uyrz7rOmMvK8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735348;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bkg3N8N/7we7zD7kYbu+YrpZLrbSbrnKb3FMjO0MgbI=;
	b=T/D+FgNlFdWvxC0ZwaD7MWW7wzbj4aIev8qWbB0lM6A+OFuzDUZ9WmusDqp6ux0wtLmA
	 /fiy+02K61GJGG8cI2tmPdiaZGcDi8C5w8YlJeUrjjtfjDuVBRzvGnL3NxSwUQx0ihGBD
	 aPHPEBWQOZcRDnv0CGyctxcgC0LjpM5uRQVocMFDH71G+eAxFE1cAJphsehCl+Qhd5b5o
	 pMbs5fQFh5VV2niZqcSXCF9s+jXPsSj4xIUUkpXFmCHyOroMYXHT04nmzPV3uqQ6uyhM7
	 o78+5d5zkzH1uNiLyIXGuKMpiFr90S1/PPVOh0g3KgFHu7Nmt+sRqOLarpXOYtB7+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGAmgPIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9877606A31F;
	Thu, 31 Dec 2026 16:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGAmgPIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7B831F000C4;
	Thu, 31 Dec 2026 16:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798735348;
	bh=bkg3N8N/7we7zD7kYbu+YrpZLrbSbrnKb3FMjO0MgbI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lGAmgPIc82EXkgl15L+ijeB/TVVINvfoUPYRH53vbzfsWfzSDO5J5w/ixf+ILux38
	 weoFwJitgJmBCxvW5SJC740VM8VKhsfnP9ADkajAxxRKZO9rMLDrDF/QpVJyR3NhOC
	 /DR9g0VmHFx5gyXY5yISJ6Wk+/T3vhK7R3A5Uc64=
Date: Thu, 31 Dec 2026 17:43:00 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Akshat Tiwari <tiwariakshat578@gmail.com>
Cc: marvin24@gmx.de, ac100@lists.launchpad.net, linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: nvec: balance I2C slave clock and IRQ teardown
Message-ID: <2026123113-briar-aware-f417@gregkh>
References: <CAMXf-7=q1ekbuY4Su1K5um1Fwqqjuenhx-dG1=xyBeQKNjJFCg@mail.gmail.com>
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
In-Reply-To: <CAMXf-7=q1ekbuY4Su1K5um1Fwqqjuenhx-dG1=xyBeQKNjJFCg@mail.gmail.com>

On Thu, Dec 31, 2026 at 09:10:22PM +0530, Akshat Tiwari wrote:
> Hi,
> 
> Please find attached my patch for the NVIDIA NVEC driver.
> 
> The patch improves I2C slave clock and IRQ handling during
> initialization, suspend, resume, and device removal. It also handles
> pending write operations and cleans up queued messages during
> shutdown.
> 
> The patch is also available on my GitHub fork:
> 
> https://github.com/akshatsmokesweed/linux/tree/nvec-remove-teardown
> 
> The branch is based on upstream commit:
> f69035c81d74357401522b7e4275fa6d7f482a85
> 
> Signed-off-by: Akshat Tiwari tiwariakshat578@gmail.com
> 
> Regards,
> Akshat Tiwari



That's not the proper way to submit patches at all :(

Please read the documentation and go through the basic "how do I submit
a kernel patch" tutorials that are out there.  It shouldn't be that hard
and require multiple resends like this one has so far :)

(hint, don't use the gmail web client...)

thanks,

greg k-h
