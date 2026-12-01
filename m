Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102616;
	b=eBqc1lxSFRaMjIKJvEl7K7OjDgX1DnAofwXXdwl2JkmSvP6zSxOvl12PoX4Bk7lgxskh
	 iN3HNzcnDvfBZINRpGr+V2wR6oZDbNVxPw3G7Ij2EWVmeYk4vjboq0d8lhJiAdllCe0Bt
	 2RU8V+aYWx1y1DNDOQewdb7nln4tCztB2nxackhUhuguamHU7F/3750CnDvX/5NzPCNG3
	 JB1SZOSgZCICChBm+ado4hsitQUCCFjLlwt6ty43yKUWwK1OdOc0VjCKkDdKOnSeupQZ2
	 oQ2riTopet4qeUe+gHiz1+BR68J8jn8+4lnfcK/y9Vx3fyxEz7GLjt5rTXK5j3Ee53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
	b=q0rmPK8G5EC/kv0AMJ/uW3Iim8mcDtoXPm4YUXh439u4yyv536m8dhooGnK7xA7uWpLW
	 Ake79mbhpDpoaKzXBAHn7nhMTKSFfvuprxEuimc2D5ciGO7XRaqLUemC+59r6yXteGFCa
	 DCu+fhRPiKc1sm7EU0U2ipvhDxZ6Rty2637t0VCv1TDOCN6wOI+0wQQyI83qDOXeIsNMX
	 JUgzgb7ik337Cf2w0I976l7SVOcpUY/l/tGMhSpacXFT9P5Hj8oLS5aH5EtvSTdSs32Jy
	 gXuKbijhdix0aEf95+IjEJOXnTcqEIxAIsp7UJooPuZIPpW2ee6lJevIFuW1IbmGh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxJGXRFf;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0C7606A325
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 05:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxJGXRFf
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10067756f8f.2
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 21:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102615; x=1796707415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
        b=oxJGXRFfs/Xp2/VJc2Rq1wGHGWwol1RkxopyrSyKMOwT6yHOaeysnMwiUcEcz1CifG
         4BzH21I38aFLyQ9WS29TUasgu07b//V8iNXtqZRitqtZ2AbeD6kF388GE4yz0hNgfWPp
         Z9+nStLNPOsA4r7ohdvdUutjtjeecbcVHeQQS14nUgudbHd8E37qNXQke4xBCqb0MOEF
         J2LsANgZOpaM1IZot60ebgrJBybFT1UXqsilPXtb5dxaRXe8bdy0bfN2LehYWlwQQbsH
         c0Vy1/MMoxKFT0jTd1sJEMv029krLl0O1+TWxDc2BThrxyoDPqCPR4n9nKpDlHjRqhNw
         1gFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102615; x=1796707415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
        b=vEQRa5r0094JxmSJDEm9jcVdx16KBHnoP0MpT+SUd9ZkgrfkzW6BgQzwlFnRtgdCzD
         jIwUcLRKYrL9kN29qIUaSRDPbRXSI/DIDfLoB8Rspm7D6jTtWIrUqc5Qn0hzt9Svj2kW
         VGo1nUkihQvoDujyve79BjgP9i++q+8f1KYArxKK3qrfZoiikxyFK3q+sLLj4ZXrkDaf
         EQYNTNqNOykaLAhMLJRa4o7cvBEpZCfXMHKPn9TwjNhzX46Fo88iz66lWz5ieu0m0ZFK
         9foa5YsaVxFFa1gUfXiSLQHHya+ConiV/7i9sXmf/e1Pe2jvFlLQfdx3NFJ3UazYFhh7
         +loQ==
X-Forwarded-Encrypted: i=1; AL+hErFdcyw6CVbqN4PH0wRFk2j8L3y5qBZ/us9wZBPjIL0CiZ3opFC0OSzLcKkOTtTNHwMtnFsA+9bn4qR8Ug==@vger.kernel.org
X-Gm-Message-State: APuU4Z8dwxxI4aJmtKp/6ilSwmpfRr9ujJ3M+mVTTjLNfsiiTE847OTj
	DLBbxxBwIC/jwyAhsWr9B2cSsf220WRucIbCUrg5jC15jIaHNZrBtHv8
X-Gm-Gg: AZFdTZcPP4lLCJIvmhe9oyo7hRWqtpAArXm67jViE7XiwiVfa3XiSo2prQ8qqtxdMYG
	N4T1TvFAFvSZrUXngPIICMPqd0VTadWzEcBlTID1wYPBTSAKtPVNoS8IXZCvzEO91kHxBxmcpts
	KMV9Xvjfj96aQ114cy/nK467OIjVSfVo3SUpXV6Hl051v6G0Yy4IGU8FYvzVJGVEzstPd3lBM3q
	hNrNXY2A5jqdS4jWvSIwAByWOsDg8TVRF9sJoF9fUMePP5s8CpC/bOGAmmJv/cRY0PIEUfOIl6d
	y184jFmUoBVWFbnlYy+IQCHtVcGSJKHd6iSTTU95EQ4DFl9CJzGLUx7tkiTpJpts7SK9iwXC7pD
	3pG8i6fqHsK5has/gzrgJeR/ItYC855gd+DjOasF/Cd6L21hZcVPhHSj5vmeCoHW33h0xCwQ9qX
	+SpJkRoC0CTJ/x8iaf15r7xCzRGMO/c9I8jAkAmQPI39E2v4OyuIcRBE377hztCDaBW8YKtMh0v
	Fh3wi7QoKstWNv4NDIBnsgSZRzrkWjODrRiApzDZB+PA8FyhnN49T+8bwW5EJrBLGYo3qC330bg
	WrxNASaSkw/caz+T9Acc4rV3sTZ/9RzzAJ2tAcw2fBdLxmdJt46BFrn8PVWax2vRxXRi3UZQ0+W
	ilAInIikAxVii/ZCWlyoe1dS3eQ8fa/JpiFTumC62wLDDvGQeF9cHO6V7AJrtNXs5hg==
X-Received: by 2002:a05:6000:2997:20b0:4aa:d196:f325 with SMTP id ffacd0b85a97d-4abb7f2ee9dmr48837862f8f.40.1796102614591;
        Mon, 30 Nov 2026 21:23:34 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm68464684f8f.13.2026.11.30.21.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:23:34 -0800 (PST)
Date: Tue, 1 Dec 2026 08:23:30 +0300
From: Dan Carpenter <error27@gmail.com>
To: Gleb Titov <dexield.community@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org, ac100@lists.launchpad.net
Subject: Re: [PATCH] staging: nvec: use dev_err_probe() for reset control
 error
Message-ID: <aw5Z0iNWYUVV8xCE@stanley.mountain>
References: <20261130193540.1510-1-dexield.community@gmail.com>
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
In-Reply-To: <20261130193540.1510-1-dexield.community@gmail.com>

On Mon, Nov 30, 2026 at 10:35:40PM +0300, Gleb Titov wrote:
> Signed-off-by: Gleb Titov <dexield.community@gmail.com>

Run your patches through checkpatch.  The commit message should
explain why a commit is required.

regards,
dan carpenter

