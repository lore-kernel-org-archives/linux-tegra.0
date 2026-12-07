Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796621147;
	b=heKiVSMpL4VUT11v3a8DW24SzXBqQxnxCXsiXKq3omaldKCOK2i9rGwH0vUFGJFOPJuU
	 1IzkxmyDgo/E5n0FzNx5KEYuCne+iu2AOLifNLWZHjBO35DcT3NIS36eVxYXvjFqYOCzt
	 4w5EYDfz69Ru/LlB5pnBoDEv6IdzKlQEH/sS4nBZhLW43U4RJh/wKb3FZeGsK5xzDYaJi
	 CCvEXwDLp8nXGP/nnMgh/Cb8y+i7kxuHUmdsvkcU9UP8HcySK/Wt5DHE+pZ7Cxzg/CtTd
	 UE/4XB5RUPNeiSvTflrGzrWi49rHVuDeWqnqPyZd+GDrHufxheR/taYL5FdzPp42SDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
	b=zM+L26rNSz92HbiHm0kg8WAqIBaiGfzx9lKlkuxCA3AaLIapqNtCCm+bvbdtyuMdKLqj
	 jnk/0eVcSTLgZcg6+oWmgdm65nZL95Mn7TmXzi0cy4jIQKtSAZEt9F84xJTmTMAtdKnQv
	 nkrEUfkCNuQov1V2tkobof5cS2mgxuM63uiQKWZCh0oET7RS4b0DemCGTBlbkENF6FHAn
	 srnmN6PQKqh1JI6gAQBYe+B/15z6wB7MUrLdc2MT/U2td2utSkjSDqpTd+ApYd/11hf+8
	 J2haffBe7yDdeScdBTGvkVoIugglma8l4+BPbdylHdKb1jM5DpKssHIOpR9IT5hKT8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ty8aTLVF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D75606A31D
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 05:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ty8aTLVF
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94961d90b79so296715985a.3
        for <linux-tegra@vger.kernel.org>; Sun, 06 Dec 2026 21:25:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796621146; cv=none;
        d=google.com; s=arc-20260327;
        b=Od091QLlbDVS/q9UL+Eq8IrJVf0d9PF5wAtU8O1yTMJqX/QnWokyVc9jA6h8rbNzLY
         F/XmC0tQ62QcQ+c6L08hgi+8uayQVP5y/BvgOkIZ6dEqPCdQCo1ygosy011i8Me8A0O/
         jilqWwkbBKtl6Qp/MYSDsCPXV+licP1Kb9CSh4NG5gau4YRG5igXAdq+SIHUjiNp0VAt
         7M0w2BGcbh7eKP/DHG3GBoejj+11X52TQuPT7RtkcPJ864VFk8Xw8+z+LLcMLGYeMyDk
         2+h7aIj3iEBtOzXmNnuBFrD7/bTlrt+fBHMenDO60ygbx0IC/6CF4QwS5oFlFuduG6/8
         /tMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
        fh=kmgPoMF1zItjdDRD2kYrUJLooKn/uU7qhnFixM59Fn8=;
        b=gnfqEgYrsbR77C5CI8tny3jA2nFApWRiUbMi06IF4ejkQHbhcqkEys9XAB7G/S1KGU
         t6WfOW4D6A/gzvOrJ0NAM3d66yGoFFD55LX7zcVAx/Bqw3TK499ox8FQEsK3X9qdwxaw
         ibzjI5xtwjm22p3SJmTfQUvP8uzO+0YXsqXEDxoHJ5u8UEvt8GZxiqGrGysF19yMBZVw
         ohrElQaa6ldQpfP15hN3pwvTi1IfULC1v0TWyfdaTUpovugNkVW/NLUNI/w/3F/PcAU/
         +HIzKnvgKfBDWNnR3on0YaVkWR1qxD7DD2dt+b0xF5B5mZvUZoKKx6Y9SgvCu4tkCpWb
         LqHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621146; x=1797225946; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
        b=Ty8aTLVFHCx7aG2GUSD3ibBHKcBFziNrAL1IRNeYJK4s6WnTWCrWfALj8101EBBggJ
         rvFFXu4kfKn914CHAX/Jzh+xlCh/+y4idx3snF3IgAnEXDWI8TFWujg2Jprjcf6SFJU+
         5ssIvDC4EPzBni9WVVbZa48Vo+ZWbFnwKqExG/77uBkiN8Ed9LB4Nhe4XGS1XIw2ieq1
         G6A87RAi0zcOMHjrygGjHDn0MM8iuajQ4KWiwByuQL9LVMYBt3UR0Nv202eVqKr8rJt7
         pITSl4DKX+fWvPhRhTy/Qmbursgp0OoPOyi4ps2lCIGfHwhKF8Q9PMT3c7VpsACACsNA
         tVow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621146; x=1797225946;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WYynKT06ihKfcIfWiyuLBBhEopvYc/f3zhElMMEp5/0=;
        b=W7X3g+LvWuxyYPd8B4XWjSCpj8U6A31vLpuYtyMwDXF8RWpccxL3VGxHFtoX7l2xJY
         YYPeUg9jacgLvHfjRbEKKIOJVn2J7GWekTJR/lK0ggIIQ2IlDTgHGbM5f1D5lv+ci3uX
         go8xWZZLnMANOOdknMaPJyH+qNBQf/30Mn7euiCL2V6K+aNaqGNfZEc3T9cqdTu4ysF5
         yhKnlIxgIwy0d9tZzwhslowzb4lTI4KKapyejuiBmY2Sk7tRu/c+ac00rRZU0tVfSTUf
         bY1YOHyg8igLU0bHYXX17VFffv6z2PdjVn7BOZNBSFK31y3NlTL3zDOFmaSeGLBPUcSI
         JyFg==
X-Forwarded-Encrypted: i=1; AL+hErHA6xlrFgaLFDDYK3KuxxVcTwHSvG70f6ua7+Mwjg3uk0EPRACtTbq9Fob92vlPxtxZh+5MN7vntbAa2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9uA5oNOKJhuJqPjAz89ntLBxJnB/fZklb+bv8IVb0lo3NOaKK7
	Xb9bbZEHuZ640XUSl52m6Vb2oW83dFRL0ttxkyLm/0/FVF9hUmKoXeOE6DushyqKOnNGXgHuFPD
	hbj8s91vtcOmFa3QYt8igjF6X8X0f9M8=
X-Gm-Gg: AZFdTZfobpgcUbSeqqnChyg8vXJJKc7gKqwzZRNyTd2v/PBxVXqfB/Bq2EpJ2XO1NYk
	w4k3PF9kd0BgNYIYcckIg5HQkxkDcWesyPxb1AJOtdHZH0R9iUGEp3ldvuKrS9RrhmlAdnWRoc+
	n6VreFpeyUgBw3+gywJvKv8pYVeblAo51JBXwIYex3JgTsQgPw6I1wiXym4Wl9+PA5BT+MPZH/K
	tjx0LxsDIv1Bqjf4TMZYa82fB6oEpEcUP6cO+Fa6yn4PlSWqiMRLRlJ5ZBBAfcFZdN+VGzfdlsG
	J/mOBg9oUMO3gY9FHYcUqX5+08/nfOd8Fj+HDXYcpyUUGMEVnNI+Sv1H3BMpx+NYjVT5oPiKO+K
	b32CTpk6eMg6R6mybXC+HWB0LqtJWph/gnifd7A+zH+V/ploS1zWralix1vLeoQe8BAM4KXB2Fi
	NDneyBJSfpF7kuhF80j54b5A==
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id
 af79cd13be357-94a82f1d96fmr1336082685a.61.1796621145889; Sun, 06 Dec 2026
 21:25:45 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Mon, 7 Dec 2026 15:25:33 +1000
X-Gm-Features: Aa3M54r6snorlJU-2Km7Hn93b0ZxWeFnQlJ9ROUB3LsK_XsDSYehHrZmWBUAqUA
Message-ID: <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-tegra@vger.kernel.org, Thierry Reding <treding@nvidia.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wrote:
> This series adds support for the GV11B GPU on the Tegra194 SoC.
>
> - Patches 1-2 fix GV100 fault decoding.
> - Patches 3-5 address programming of non-VRAM aperture IDs.
> - Patches 6-10 update CPU coherency setup and allow use of coherent
>   memory for USERD.
> - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> - Patch 14 adds the GV11B chipset and MMU configuration and lets the
>   Tegra suspend and resume callbacks skip devfreq on GV11B.
> - Patches 15-17 boot the ACR loader and PMU firmware, and have the
>   FECS/GPCCS/GR setup.
> - Patches 18-19 complete the Tegra platform configuration for GV11B.

I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
I already had 9 in a local tree for spark,

I think 1 just needs some fixes from Sashiko for turing if needed?

I'll try and get to the rest tomorrow, I've done some of this stuff
for Spark as well, so I'm trying to see where it overlaps.

Dave.
