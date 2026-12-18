Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633889;
	b=c5K57SEm7kYf4XvELttrhuqqekhBMMFCuJ2B9qmsC51IzdVwDokE8nxUxUmebs6LzEXz
	 aDmZA7vWEOMNMkOhGZrs1SHP1GOAhGjt7cFFlyZ4/CsghRCdIQj3vhXzWbJMsYE8aHFav
	 21yQA8KULbkDlvKnUg5XJzX6sVrrQ657r/QiIODks3/6xZSrUXh5o4gK8nv3/6qsggG1H
	 pKW93B8gT/246E2C8F5iRaOHLQCL3VfyEGvbVI6gQCbalhrateCQ3+v6UJdjHN9hqhYME
	 QeII/dmIJ5mzXkepIj/SZ8P76fcge9RzIQaZn9UqzgMVfe8ocSST6Fgc85YpvgadFLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
	b=Km4HKY8sHBQW3DsnlOy9ubwid+XnIQ+NKfq2B4moAS+lGQ9i9Ko1yjuUyoUsbx6dxF4C
	 dhO99/ocvGxkUt5cMSWaN7SGvebyfUZ6dZLhDAvmNO5f9/fQJiYBdWaEwKxYoDfTCBD+0
	 7iORTHAP7FeNCl4cEO3+nD0TS7oUByKkuLwK5pnMORe3muAu7OehIZjtila2UdYqLneW+
	 fnfLScrVrz4IGP6ty6lmXfSIwz6qDgtzAzUhQEqmWxDjX7rcAzfpNh1Em6Qb8+U33+OPT
	 H/6E90PApA3KOKrP8JYutKPa7RhETwD9SdCUBqFNF32FxbiU4MAsIz2dV674pwvjsTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmIsdewh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32115606A32D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 22:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32115606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmIsdewh
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1176788a12.2
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 14:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633888; cv=none;
        d=google.com; s=arc-20260327;
        b=TH8ysfaE7Svis4vw9Qrh3G1J3YvoEFjn0IQs4uXoqhfM9+H03EG2eX1DJr1uC5HXFU
         SqoPkOhmb/ZyRY3mRttwNB7x7LUvXRHuclJRmabk8n7XmvzgD3f6SaqG/RE+kgp/OBz9
         6+alRO9y8pGRJydKU3D9ywm1fJ+9KRmb/zc/gUye724wp1+HeqsfUezIhMQUmjxOfDCB
         6TT0GeetssigTnvKIdyQwqHaaBJ4H8wArXLxvlpG3KayfVnJCzp/ZTBTMoBMwJW9qFq5
         KxuAQpBKlHPgCR/4j09WHBDLAI6/2aiiQ4zqN+65pLeIO6vl9mzifJm2jt623/fLf1ED
         bHiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        fh=WdWBXcdP+w1+wm2h5kiVcyhzTufgTLklwAVqbp7tLPQ=;
        b=X6siFH+Z5qgKz/cOa7wgLUrT+163TiCw9IMO+4eQ9GsYL7BS0DLiDdNeePUIwZ9KQo
         FOzBG0Ipwwxidm1G3vxFTgVNEscLnV2ycj4ZTs+fZ8H6anp/HNkRdUhLqARjUFv6FjVO
         jZDGFCnDKcsqoIgilspAJNmTm56vtPX5fvGrCWlch4yo3GFS/atPH6rJ/seOZjz8DYUO
         XOwYGXPixXejRK9Qv11VqZNe52XB+BGgD15tSLzqiPWXtwYv5OzsQH/mXWpmnt4XOdfo
         r4OrZWR1BiNPD9G3JUa9CdBsibOpkgZPfg9MKgrLDPqzas/dtKs1A0Q3GH357P4hQDyl
         QbvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633888; x=1798238688; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        b=WmIsdewhJ5col1FvXZZXLzCzVoStGsuICn386k6CZCw58cetusrpH+elRQOHCGvGep
         ugtNlZoZvFM9Mg0JjyRrw8A2R5mLm/Iq4cp1+7uDR/FWpbc+fNSjHgxBOl+sSC35MwjK
         EttUt9qHv5Acz0D0l6rIWQd5WLPXndrjjENj7OLmm58GtA5SWv4XL4gQOH+9aS+ln2n/
         sg+DRtLyZRpahRkJQLs6fPMN+L5M9fdjjSowi8+CRubMTtQVj+fV1R9oWX4AAwyYBbz6
         l9Az5KA+QJ7GZq6rXA6ume1Rsx8baGl8nekXCRuBMVYRuDuKuVU6qNtnClQaojuaYqmr
         JOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633888; x=1798238688;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        b=XC3WXyOOZkk/1cq25xEkm/SgC0ZiagDk4JQdBDkQ7vapYZdEVh0Og6Vkd0GWBqNdtr
         vLP2aWkP2cfJQsGEzgubxq6YJcsrezDV47ck25aP1WCl+bTbs3/clSqIM+FL9/KPQP7D
         JDaR3BZG9Eg1IXZXhSBsQMcONQcl/7FDXDaQhN3pJiVmQ08MzKr7kObnkBwGC4ECSCHz
         W21inl4R6eVsn3pn2CUES+xiGoEGgllST22/wf8SKtgyk/8RRR0iZiZ9D3U0R5LMlQ1h
         vj+REyRiIKlT7qwjAsDP67FWsMizM4PVqOaD8ubBS2+fqP8Pa4pgMGqAC5Pf5XTjsNQG
         oMPQ==
X-Forwarded-Encrypted: i=1; AL+hErHKbEXi1Nk+0QEW5iSHUQ+Osl0NkmQgzyOGQm0yJCyoB7/R+Rlf/JVoiMmeRqXSVNuQpeCUWjKYy3AkOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uETAzSQfZjD6OmPZPGk5k96b/A5UMyJmEmWRfb6CbophuSmwyfg
	1taTbfYZabpgXzQ8aGvf49frW1vvPRS0R9AcTCFd8/IITx1Wf0MV3I/1rqeWymbCJBMdITNQFut
	ajl8omYOYrpeB+Nyb7FxW7qkbhh0WFVA=
X-Gm-Gg: AZFdTZe8ozKhxocDsa6kwlQwh7puwEKnjzU9lunbHYe5gPvCH9ckQ75TvsXu0w3pcDJ
	aj+vRs9l8pPkYdlMEedOw53jTlm99fzm+twJjBa3KRChVa3Pf9TL02ysk20zBRGMyC3+nfL7ORW
	kSYzk5IFNGmtlxLFMYbymb+gVB6nN+SwRaqfQLA5hq/A7RDOZTYwmHg687hE85rOVpmqM06uFRd
	+fuidpcjQos1c2W0E8MwB4eTYQ27CQ9L58twh1/oF68UINnRgEA8vZqFnKmvZuJSGmqmpHku2GK
	DzfCODluG53UW2BsW33rg0aj16lFKyc2iw07d77egWehRBboy0grqSeQvELMGJ2LA0ymGxr4IMT
	V9yCkyLlGVMyFM/Go3wSbRoIjaROfC5QGuNmOJ6BueI0jBCftb6wq0lDWRQRiggz/ediTHZ1LG9
	TmP44YI1YH+/vRl+s79rtkPMQf7zzcg5sPhOvcO8oRyuPu8ZFPCDiI3vl0TgC5AVLe
X-Received: by 2002:a05:6300:210d:b0:3f8:e0d0:1de3 with SMTP id
 adf61e73a8af0-42cb777ce59mr44500637.46.1797633888392; Fri, 18 Dec 2026
 14:44:48 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218215027.21486-1-janlugt@gmail.com> <20261218215027.21486-4-janlugt@gmail.com>
In-Reply-To: <20261218215027.21486-4-janlugt@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 19 Dec 2026 08:44:33 +1000
X-Gm-Features: Aa3M54oq7ci0id01RhlM1DhxKdhbIdR-quc-mrpHCcaBLeg8c-tpaapB2UOPyuc
Message-ID: <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: Jan van der Lugt <janlugt@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>, 
	nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Maxime Ripard <mripard@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Timur Tabi <ttabi@nvidia.com>, dri-devel@lists.freedesktop.org, 
	linux-tegra@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

At least this one we've had patches on the list in the last week for this

https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com/T/#t

Dave.


On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt <janlugt@gmail.com> wrote:
>
> Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
> buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
> reservation object, which also holds the fences of all GPU work
> submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
> unconditionally, so moving such a buffer waits for all outstanding GPU
> work in the VM, even when nothing on the GPU can be using the buffer:
> when it has no backing memory yet, or when it moves from SYSTEM to TT.
>
> ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
> long-running job is in flight, creating a new buffer therefore fails,
> and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
> in NVK).
>
> Skip the wait when the buffer has no previous placement, or when it
> moves out of SYSTEM placement into TT or has no pages allocated yet. In
> those cases the GPU cannot have pending accesses to the buffer's memory.
>
> Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
> benchmark whose compute jobs run for more than 15 seconds failed with
> VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.
>
> The cause was found and this patch and commit message were written with
> the help of an AI coding assistant; the testing above was done on real
> hardware.
>
> Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
> Cc: stable@vger.kernel.org # v6.6+
> Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
> ---
>  drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index 6dcb92575eb4..a5bfeac0870b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
>
>         drm_gpuvm_bo_gem_evict(obj, evict);
>         nouveau_bo_move_ntfy(bo, new_reg);
> -       ret = ttm_bo_wait_ctx(bo, ctx);
> -       if (ret)
> -               goto out_ntfy;
> +       if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
> +                        (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
> +               ret = ttm_bo_wait_ctx(bo, ctx);
> +               if (ret)
> +                       goto out_ntfy;
> +       }
>
>         if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>                 ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> --
> 2.50.1 (Apple Git-155)
>
