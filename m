Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938241;
	b=SaarTl2Jbu5ah5z1W+hE4KDKAoOdfZvOQqU3VTT8zotWbophq1zTNqJCGrzGmhMAraLm
	 tC2qIOEHeKK1VpI0lzthAIgwTL3gH+9itMcwe49rlT/14HoXbYLeiscMjU17BchoX5ezx
	 S2u5qY2JUiqkJmaNdDaKyBXdx6j+UQwGwexpYv7WvPK1F5Mi9eSDhh21ib44ru9ZAHcob
	 TPKwjyk6Lx3+Md17Zj3c0+619KWFJaB8lBp5Mssp11Jo9ICdFeb6rwj/FwNQ/ysgh2EbG
	 R9GzFstyo2bljttnVl4ZdMkS1juXWm0XFpMRt/8aBab8W8VR62gCfw6l0Hw1QDpDQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938241;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=E+vKtzFzNRzBbXEBaL+ViXb6AOJRe/Ch1uOBR4sYOlU=;
	b=hJ47y26VMXTn54+Rd27kWHyBljsGJ/sXkgGm4LQWxldiXIbrzXdjk3MaTzBcfbgZuDBN
	 l59To0omuMMHk4QcFLHU6kIpshTnaYYv4JZmofPP2qrqo3xAfyPDvN5OxG+DbR7a84Eg6
	 KBYaqyJg1zFxMnoCP0JIWS4iIK7BkX7XjqNWf3HAy/h54/TWxvEO5XwW/pDno0HSi/FIa
	 mUkzA3+YRpFZGYJ8keOK4uen0MHtc94HdxGTEgpIhyGedgzD6klrKyvstc7QeMGYsDGBe
	 fuyCjnJEOesAhh8dzTBtteqODnzjVU2SOb2K9MW3ms5AsJBOTwTSyNfKbHwGcb6GziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kpRIfGiF;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112E3606A333
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 11:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112E3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kpRIfGiF
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261222111719euoutp025b04e96900339d24dcd8f2c0aa3f4ed4~zj02SF-MJ0414304143euoutp02F
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 11:17:19 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261222111719euoutp025b04e96900339d24dcd8f2c0aa3f4ed4~zj02SF-MJ0414304143euoutp02F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797938239;
	bh=E+vKtzFzNRzBbXEBaL+ViXb6AOJRe/Ch1uOBR4sYOlU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=kpRIfGiF/HY3XXqKlylaT+6Bh4sQ0zQtOZ3BeUewBK81z4A3R/yRNjq2xOoRI7dSU
	 xYOa6DW4RrRBZPXIq2xKF9CeLKLnePBSgsyt85oxsR+5/7y2tBCXMYyzcRcJKa0sAB
	 lE6rM9cUbKImLe90/hIj98jWQ3DY+UGLDHZmF8Hk=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222111719eucas1p1b5558bbb9f5c6a768ef410143a12c328~zj01411li1696416964eucas1p1K;
	Tue, 22 Dec 2026 11:17:19 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222111718eusmtip29a9af207826fcfc80db1452dbd9dd0b9~zj01RBNVJ0844508445eusmtip2t;
	Tue, 22 Dec 2026 11:17:18 +0000 (GMT)
Message-ID: <80a78ce7-784c-4e12-ac60-72ec628a2df6@samsung.com>
Date: Tue, 22 Dec 2026 12:17:18 +0100
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v3 2/5] media: videobuf2-dma-contig: do not skip the
 first sync of a new buffer
To: jerome.berclaz@proton.me, Dmitry Osipenko <digetx@gmail.com>, Mauro
	Carvalho Chehab <mchehab@kernel.org>, Thierry Reding
	<thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, Sergey Senozhatsky
	<senozhatsky@chromium.org>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, Mauro Carvalho
	Chehab <mchehab+huawei@kernel.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261219-tegra-vde-fixes-v3-2-4ea951c0f2e2@proton.me>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261222111719eucas1p1b5558bbb9f5c6a768ef410143a12c328
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261219221824eucas1p1d46b83715c94ce21c30dcba65d088604
X-EPHeader: CA
X-CMS-RootMailID: 20261219221824eucas1p1d46b83715c94ce21c30dcba65d088604
References: <20261219-tegra-vde-fixes-v3-0-4ea951c0f2e2@proton.me>
	<CGME20261219221824eucas1p1d46b83715c94ce21c30dcba65d088604@eucas1p1.samsung.com>
	<20261219-tegra-vde-fixes-v3-2-4ea951c0f2e2@proton.me>

On 19.12.2026 23:18, Jerome Berclaz via B4 Relay wrote:
> From: Jerome Berclaz <jerome.berclaz@proton.me>
>
> Non-coherent MMAP buffers come from dma_alloc_noncontiguous(), whose
> memory has to be synced with dma_sync_sgtable_for_device() before the
> device uses it (Documentation/core-api/dma-api.rst). The direct mapping
> allocator zeroes the pages through the CPU cache with memset() and does
> not sync them. vb2_dc_prepare() does that sync, but skips it when
> userspace queues the buffer with V4L2_BUF_FLAG_NO_CACHE_CLEAN, so on the
> first QBUF the dirty lines from the zeroing can be written back over the
> data the device writes.
>
> As for videobuf2-dma-sg, ignore the hint on the first ->prepare() after
> the allocation. Coherent buffers, USERPTR and DMABUF are not affected.
>
> Fixes: de27891f675e ("media: videobuf2: handle non-contiguous DMA allocations")
> Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>


> ---
>  drivers/media/common/videobuf2/videobuf2-dma-contig.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/common/videobuf2/videobuf2-dma-contig.c b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
> index 94e00e6bc0fb..3a546be7b328 100644
> --- a/drivers/media/common/videobuf2/videobuf2-dma-contig.c
> +++ b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
> @@ -44,6 +44,13 @@ struct vb2_dc_buf {
>  
>  	struct vb2_buffer		*vb;
>  	bool				non_coherent_mem;
> +
> +	/*
> +	 * Set for new non-coherent MMAP buffers, which have not been synced
> +	 * for the device yet: the first ->prepare() syncs them even if
> +	 * userspace passed V4L2_BUF_FLAG_NO_CACHE_CLEAN.
> +	 */
> +	bool				needs_initial_sync;
>  };
>  
>  /*********************************************/
> @@ -126,7 +133,7 @@ static void vb2_dc_prepare(void *buf_priv)
>  	struct sg_table *sgt = buf->dma_sgt;
>  
>  	/* This takes care of DMABUF and user-enforced cache sync hint */
> -	if (buf->vb->skip_cache_sync_on_prepare)
> +	if (buf->vb->skip_cache_sync_on_prepare && !buf->needs_initial_sync)
>  		return;
>  
>  	if (!buf->non_coherent_mem)
> @@ -138,6 +145,7 @@ static void vb2_dc_prepare(void *buf_priv)
>  
>  	/* For both USERPTR and non-coherent MMAP */
>  	dma_sync_sgtable_for_device(buf->dev, sgt, buf->dma_dir);
> +	buf->needs_initial_sync = false;
>  }
>  
>  static void vb2_dc_finish(void *buf_priv)
> @@ -220,6 +228,7 @@ static int vb2_dc_alloc_non_coherent(struct vb2_dc_buf *buf)
>  		return -ENOMEM;
>  
>  	buf->dma_addr = sg_dma_address(buf->dma_sgt->sgl);
> +	buf->needs_initial_sync = true;
>  
>  	/*
>  	 * For non-coherent buffers the kernel mapping is created on demand
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

