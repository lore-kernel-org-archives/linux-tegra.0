Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608579;
	b=P5CCD+Ch7JVBVHgV6Okjh4Rxk4hiIJJlER2Lmd5gjxccYoXUU6vU0tOw0o8WGPko3O7W
	 AMjRzQficaUGAR2eow4WFy/UpUCDlIe57tWn8aPAckKvxpDP2nyQDV+e2kybDK9YviuRf
	 Ao4Zx75vgvFUhCH6Oqj2Pc57GEf8074gf0rT7J2UvxFYzAQO9rKcwwmIgdKff1zkggwcv
	 hJlg6njRmGZQ/nQ1nZ/xq3N49Xwqs8hqWuPg4iXsoEIuy0o2zrEPhJaIJcB7PpHmw6N5G
	 Oe7qXNd+xNfV1yDKxP8BCT43QC43u0dTeZIDui+G2GYigKhtwR/G7i5Tk3IfjPsldHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608579;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0akEgmD9jO0WSvAXAgf0r5mrJZO6ENk/36Bc9vwuNx4=;
	b=2PcOq+l3t1CQmw67EGFYZqj+bBjeXAJ7dMXvzKymXx8FmdMBls9ATAJ+df5NNPKry6vU
	 +QobKk/EgYPQ+E9owarBmXs5XL7IaQDKycNuFSBOKAqsMIBHISpQh0S1D13ktKnEPls0b
	 +ekAS2/EJy2PBbqd6ate4dYZ5Cg45/bD2gWTq0haVGNwIN2kCqEetJgulz67CZ+x/lX4k
	 0Pp81wK2upPBPIkxM8KXDrvsQIcgKAnGPoxOM3v8k8avZlkOCKBeNAvo/LvCPO84xcegC
	 aSHVLR4F2SweagdQaKepdAI11+fRZznPAubjV+oavLAhJIkQHgYUxBMdwUiur9YnPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dBMcE/bF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDC0606A31F
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 01:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBMcE/bF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713A91F0093B;
	Mon,  7 Dec 2026 01:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608579;
	bh=0akEgmD9jO0WSvAXAgf0r5mrJZO6ENk/36Bc9vwuNx4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dBMcE/bFNz4DqvhZk8l9fvxCqjcs1gvonI8mAc0MOD/x23JRTh1ToN394zVKIRJdu
	 ZhRrVcAgZT4lI7nE2xZjCNgYAFwCaGDNj4rWp4FZEaZjNMu4DJ88UxepYfcoWu2n1m
	 ZGNgC7m+cTzgCPDjb9GEmr+W9ju/kI10MhbHHzecbvs4QIWQ33/aAB9WGNZjoQkDzY
	 UI+uKqY0ablNj67c47Wi10tIZ2MX3fdk9+rU1ghGRAcJzBKBSX0orcxzqHt6urHuk2
	 kRkhErA0Msfr7E//zTw9R22lb6tY1iexknNB7Zq+0Qad/oOq8sFgpQpq3sgBfV4OUV
	 lNcXFdEVKB3AQ==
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
Subject: Re: [PATCH 3/3] soc/tegra: fuse: Handle unknown platform IDs
 safely
From: Thierry Reding <thierry.reding@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
 Kartik Rajput <kkartik@nvidia.com>, Arnd Bergmann <arnd@arndb.de>
In-Reply-To: <20261126063057.3245315-4-jiangtianfeng@linux.alibaba.com>
References: <20261126063057.3245315-1-jiangtianfeng@linux.alibaba.com>
 <20261126063057.3245315-4-jiangtianfeng@linux.alibaba.com>
Date: Mon, 07 Dec 2026 02:55:59 +0100
Message-Id: <179660855922.311732.2220792426880381733.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1010; i=treding@nvidia.com;
 h=from:subject:message-id; bh=JJqj5k71HP2yEV/rGEiDSFvIDZJdwjoQ9P6+6eCl5W8=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFhI62sAh5Y2T929Bqiv7iBXX6KRTr+GXr7l9k
 k/hY+WXxEqJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxYSOgAKCRDdI6zXfz6z
 oQpPD/9pj8FnlcslV0IFDdpibcyqGAcHTvwJS5nZMsGuR4OK3kuVZh8BzlWJSlB3ERW5IcDb4YU
 JVQWIXYxo60adun06due42hZT7ub5ICHPLvkAQXu4ZlnBZCXTNRv1uzZqqMlovtSB3yH6NLem1a
 ztORi3+FrFfKPGiUR2F9PvrtLfnvX3NzwnZqsXiaJE2DzTnuiu0zK+s2XTWd5kZKd+tCZe95igo
 N4680UCuK2dTWlEFIxC4Z1F6Mg2Vn6S7G/k0VxYUnixTrQ8XSvY45StnLO83WB6NsHWuTIzPKAq
 P+ky98bpHmJWDQEKqIu5DdwLx2ERC7XFoWNqeVeHRlpYaqcD9501WibGDzUm4J7CCdi82Oi8Bga
 SFxNOtsMmo6p6VA1TYkxsqpDUTpGCvENf5eZAVc2OOpdQlJXJlaAF+z1O+lzdAgU0M6TT5pKn5a
 0Upxzxtl6QfDjYC7/JQWlmy7va4tkc7VjsHPtIc+qZ3sZ7JcSIruh5KwVIkg5CknqkQAUj/o6XA
 8/R0llrnpiRixJwul9+5YfNpMgSMODPBWFV3jm4/dDqpNM1I9q2kZ/dcZvS2Lze15VSA2rpJIak
 IavfJ/WcTmrftPWmqF0SHRfvv+KsmrVdndzLOyZ+9uDn1m2BqYInzKLaY1uGbFuyiU/k1vPJyd0
 cRHQylgzCT2/Q3Q==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

> tegra_sku_info.platform comes from either a 4-bit HIDREV field or an
> 8-bit SMCCC field, but tegra_platform_name[] has only TEGRA_PLATFORM_MAX
> entries. Using the value directly as an array index can therefore read
> past the array or select an unpopulated entry.
> 
> Resolve the platform name once and use "Unknown" when the value has no
> valid name. Names for all existing valid platform IDs remain unchanged.
> 
> The issue was identified by Kitta automated review. Qoder AI coding
> assistant was used to analyze the problem and draft this fix and changelog.
> 
> Fixes: bebf683ba682 ("soc/tegra: fuse: Use platform info with SoC revision")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

I'm not going to take this either. The list of supported platforms is
fixed. If you run into the case that this covers, you're not running on
a Tegra device and you're somehow trying to fake things, at which point
who knows what else could be going wrong.

Thierry

-- 

