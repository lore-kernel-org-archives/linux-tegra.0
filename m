Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797176853;
	b=NzJgu0OM/qWPcTCxNHt+Owa96fybxkbhQBkATORKqlENUZqNB4PwqKJaQxpRO3xSTpJj
	 gLqRaZJnigtcxOzIrcNT/4tTI2kL9q2b5nE1tJ5Uz718CdkjN6T+vhBySswixfR5Qau4J
	 uNqjSaAkq3F0Pav6AzQoUypMR55MtbTbPzsOy8bM60KQ/rYZyUGTdzOQp/4F35vjHL6ZY
	 zRCKjWkCag3YcZSLVyW3hq+vIPeApqBhDWZePz5kainsmqwbX6tFY53At7HKnd8atp7L4
	 EauVraLlb/zHRW+Kf+kasnHYJmep7jitf7GEwV9wNUzvYJcLUPqNKdbPZq7r0ADQe4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
	b=gVVHPlpS2vPvg30uP0lPt6FJgGx2c8sUM/ZYDNTvFat0GViU/pZAcgLZvtW0rOd26w1I
	 jf2yQc+qqOa9PLUdRj7DC7T5qxrbuMyH6U5lYblI/gKcMFTz4Y0K6TVu0aYfgS9TfIx80
	 Lfhkqv/yz5bQgjpfr0MlZnCxNl3rkQwuK6EcwPRdpUI2Dei8CNB3ZRyBT4nrvjABfF0+6
	 69vt8HLgty9mo+gMC0VAABBr6zB0nVL48hyxzLSb/RsEydMCPE2h9/e8YmzZe3b2z/IJW
	 9iRwtxtKb4RgVmFZXykIy6VmGeLeG8CgSTivEJY4gXUq/glRPNFIIy4Zhs0Oiya1qlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu5t3E8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FDA606A327
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 15:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FDA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu5t3E8C
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b2d14968c9so19992277b3.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 07:47:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797176852; cv=none;
        d=google.com; s=arc-20260327;
        b=UjZXpmN0RnFw8bhp7e7gpl76y094EbcXRFQuJ9J8mESwz0BMi5YxxAT+mWrUeOtzgI
         t1sV39VHRRL1KG34mB6wNy9AY/ggC3+Zmik5P+yzE0ttcBVdLMq/UADH58HvCyaBubCR
         Xl+hGlBUap9jMIWbuudUy98UYbyU3hujbvzXHwemqQIJMNEd2LC4AuEhB+nxdQ0sBp9L
         +95x6udxoiMMLYH6b0pMnsZcFW1pJoNTrpDlcz00vfYt+9juS4UeCblN7YRI0RTxUdH7
         tUkxMfxhpjvv8aOQgvTpOwD19A7OEa/1LCbkUFd5jo2g3vn1lBRFi5t5fDypGXBFwcC5
         2M/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        fh=/4GZkqaoa9nnhMyJ8Wcrdw9Tv4dZQLUMLOoy2I7Jw0U=;
        b=lytJYP3u00itqOC7wrSaVOGGjgLf48dIUA+tlbEmIz7lg5k1d2CJJOezBE1RIAMVE3
         RB+cu8pSa/tck/csEA3BvuMywVnlGCrx1IKONbujLJTbTcLzVs5dfQevF1f5/DnHlFNq
         mlNpk4tI9Y8R3g1eN6qVbPVyyqCD8a3bIXeEMS4jZuzf39xUIi4Cy/YzG6cu+dpXf/py
         PssVe2TTJV1p44VAq8wBVArq4o0+NiO6o1uVWWpUgkKDyoBcfpH8JnJvP6ivVBPPelKR
         ioMrOa9+KMvKpKXR10/UTYf+7oEWv2NCe0fzfNpyxd/DFvuTeAGcj4amj+Tn+RrXVffp
         FRKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176852; x=1797781652; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        b=lu5t3E8CJwUDXGiqB8MCCauFvV47EiF/KrQupjutG5k/Nd697MEIjt5n6Jkl2vbQO0
         P2dschBEwOMn58QVOrDLp7tyO3sPReadrOVkTTmsCyNnKFFWNvSkXmuepbGXIWlzoXui
         a0R31ycZfKrDiBrE6xBYqZF18iB+jul+Z/CmVxGCZkKI+/b1kSZoRy24C69YltBwwfMg
         b72AqeniPXgf12bLDTDSVBfJ+dI6UhdciBCMLLfVp42k4lG2biJz+QU7Bd951pbh2uDA
         TQvJE/FPsBvKIUv3BLspsQBTG/x+59aaJtxYsxDwAuHrYkDuthAmru4zls1aUGnWjtWC
         K77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176852; x=1797781652;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        b=I5oqlaJ89t+UH4ySEgJd2ss4ODKpUFAT5hylkObTe64dOqEDg79nXpgoQZRLJdS/O0
         bz76RMlZk/q7kmk6zEq4xg5INh5pM0Qq4xpVp0b17K2f+nzjkPAesSN0j/JutYDWSp6C
         TzHpbxGrUQZsE5hue/B36N82zFwmUfHELIk4/Ld9Bnk5ayWoQvQ3G7zbaixPlkPIelQa
         BBPjt4nwROeCiCZvzk2JYySAVkInFdCpQehvaHTR6no8sdpOfYq06/4m9xMMTHPbs9MK
         cb+t/y7Ujblj1AVXoYBUtV3+JmnYopTGuUPJpmG9OtaXqDWLn/wPvOSdTY651slwoA3I
         Q5nA==
X-Forwarded-Encrypted: i=1; AL+hErHUhZpYj/WTUSEupWyvYq26BH7UpmdZC/RTG77QGu0A0/JNFCPstgy3iIlR7sTyHdHlCbNxC3A8BGn4ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoEuui4dgz+IxTbd2bjtSM7krZlaoAwPHMk7XfeYRp+4dOuPgQ
	nSZ0KuS8bocoJYDcGhKwFHj48GQBcWxm0c/nA1MuHzshAeGSjMNwCJodGPIndVM8sTERISCrfp/
	fFjvUZnaYhMFCsOlZ76Bffkjpw8UW748=
X-Gm-Gg: AZFdTZefVr+tZbadi/QCWwc/4uAdabyMG7zEHyypn4bYo+7a2oHqtEYacm5LyZFCjLW
	uJWfSZFPMleaeug173aWXSnqp+eQacwXpSFKIgLLSQS7DOtT5/KfrHRtFmdk5tS9E9VgadqP/wU
	fnWYiJ1t9ILT+H7lEsSsZRbjJit4BXCekjt+VnweLSo5tVzpSSCUkeuhkCsxdOljq+OHwo01G4O
	LNg57+Zb7L+RSL/XISqHkX6o5XMtdohHZBbhuGepDqvJmpR+qUGosVyADmqUtWAKdBHfX47i4Zf
	+Tr2ZkFHhYxozDntWfCmo0IFARVBRjKhtY/g1YdAa6kS7G3I6SbsUENtOEt8mmaDdzWim0RJxN8
	RZKb0EiX/lhSZhrWULKX7vjhuNjyfRsHdqdXidKPPgU39zCjUJnsR/NlY77pmr1YS5vNMpo7TbJ
	RRKj9RRCYjYIWDSslyL/VUi0CtjaZnpfuxj7uhenVsn9nu1PTzfFoNchPqFN4MdHDEwvtpQS6x0
	NZuHPTali+pdcW3x3sMgip6FN4A4qg79AlCib12ABOIcUVxSBDZQaudnDpplJ/wZ7c=
X-Received: by 2002:a05:690c:a616:b0:8b4:ce75:d141 with SMTP id
 00721157ae682-8b7776a56acmr5805107b3.57.1797176851429; Sun, 13 Dec 2026
 07:47:31 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Sun, 13 Dec 2026 07:47:19 -0800
X-Gm-Features: Aa3M54rDafMFFbcFvv4kxGr6t5qBqIPDx9m87-a6M24IfkLnj-SciTgJVHt2gTk
Message-ID: <CAE5sdEgx5H90ZLm_KZANrvbRLnaYACrzshuCqiH5aZjwVLUd=A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: tegra114: fix PLL_A initialization for audio
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

sry for the duplicate fixes tag. I can respin the patches after the
review. Thanks!

On Sun, 13 Dec 2026 at 07:44, Siddharth Chintamaneni
<sidchintamaneni@gmail.com> wrote:
>
> This series fixes two issues preventing PLL_A from locking during
> Tegra114 clock initialization on systems where firmware does not
> pre-configure the audio clock tree (such as the Microsoft Surface 2).
>
> Patch 1 adds the missing 564.48 MHz and 552.96 MHz entries (with 9.6 MHz
> reference input) to Tegra114's pll_a_freq_table so clk_set_rate() can
> satisfy the 564480000 Hz target already requested by init_table.
>
> Patch 2 programs and enables pll_p_out1 at 9.6 MHz in init_table before
> configuring PLL_A so PLL_A does not depend on bootloader state for its
> reference clock.
>
> Both patches were tested together on a Microsoft Surface 2 (Tegra114),
> where PLL_A now locks at 564.48 MHz and the WM8962 sound card probes.
>
> Siddharth Chintamaneni (2):
>   clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
>   clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
>
>  drivers/clk/tegra/clk-tegra114.c | 3 +++
>  1 file changed, 3 insertions(+)
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.50.1 (Apple Git-155)
