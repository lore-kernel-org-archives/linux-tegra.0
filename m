Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323292;
	b=nsDRd8nyGAoHDSVp6Bi3/VNQG6rG8MtyVqNqhg4OpXWidvVP2lqpfcRQEfUtBXpYoejg
	 9iesm5FmS6wOhg/lbixq5kcP0X4wf3UL/8JaRBMVx4SLjgCww7wibDTw2eYGXaw4Grl7k
	 fQUg4flzoXpD6+1odaGHuukUvTPVABQbWRVLoYBEjdKktiWq+YtJsU9QxvzChnJeVIpjQ
	 FCeuWV7AZXy0cAdyVU8o4mhR2iu37SjH/0mWxhd5IOWw4eBOc7ScGcfIp/eUKqnEZyJD+
	 S7xGc1ezI+Gv2RSFaqfBjsUDv7V0cP+79B/VkDYv7EbsvIEdPqOyk2fKndzXQl+FRpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=4zM0dLXRqsspHLzC7V4Ar+Qj0cDTkW4bi4BxTqEe4lO9NOMsllQmJ9ra4g3DGAqbCScc
	 QzgIZsFMnd9bC107ZBtiXG+sejPZaJ/rbqNFZa7kO7IZGOZ7tRCSJaFHTRcZIr9+wNps9
	 2qARHxzQ3lVNCbXOZwsezUI12y0BGs7Mfx6VxFB71C4e67mfCN7EtdZ+a5q2Xx4IFaoYj
	 PJDzeZi8MVLHmDRtrcNi/P6beeLpJSdyqFToQNNt4tKBdUVWKewABOTVoONZvKgXmbf61
	 vIKQmYcB0kVwcIfKSzhzqxsASUWi8/6hILMJ52sye9DpQfNiSV5yhPhgvLmOad/3xqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqu89rj8;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579CA606A32D
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 18:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqu89rj8
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so87527c88.1
        for <linux-tegra@vger.kernel.org>; Thu, 03 Dec 2026 10:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323291; x=1796928091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=gqu89rj86TX6kIByQxq5DE3q5sLKPjI64DeL9TmMR5B2X4MF2xu82SgAT/Saramzrm
         rUZRFTznythwclRafcZxfR7fX6WIdspy86055f5qafCtir5TtEBNh0EL/MXWxvpQOVEI
         ltOUCVrD0vkhDmNR7PbXMwFW89S/mtM7Y+G59Dk03ysh0C9yqVqaQ2s6fyi/pCo1ruWb
         6RBC3qLRb81l7rq8fl9s2Ma24tFOYyemSHb8TBxlogG12EQth9MfIa5KJ1fiaOOaBgBk
         It8pXcyIi4CXSy9nfH7pOCDZQmm8J7F5iViiFVqTzt+yYBHUB1LKMDpJWJ+EM7Cjg7iH
         ry2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323291; x=1796928091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=zz9KhiAAGh7a2PArvHr+/UoH0MDcYG13VXY7IQy9Nf/W8pI0IBe6gZ6DRkpwbp+kkO
         Z9mhd9S2DvPKYzNl39EKd0dVA5VcjfN0xBfNn4MESCjqx0GaVMSRuQmCSA35BjxY4t0u
         wwLsX+1DtRMVI1MHCnUwUOWiL+w0OgizH0LJXO+o07uIktv4z41OgvqUDgfhURvzLW+G
         vSKp1HFVaXYQTQuHcQZF8IlHe0FcCW26vf33kmJMM8byoKpfPRIhGrjMGg2qpV6NnrvO
         ZN5g6TAKeOhc4L7ZetXiyI9MAch65tx4vczJqJPucnL3OMA9P0M8DvP9wr83EZ5XMiq1
         2Now==
X-Forwarded-Encrypted: i=1; AL+hErHZqIytylm26dgFo0Wyp2oOM1sN6YDGhBj8RaeTma7l8h0sMkY4UOhduNo+XxdMK6EPeYK/jt8/owrR/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dSyBSvZuQFOlIQl23nA5qCYki8WAR3Hqan1HaAj1++6mqT/tc
	qFBFPH/ZwYimFI/jgoNTOTmHKMLEJefno0lU3jYnm7yO/huhDmW8CHoj
X-Gm-Gg: AZFdTZeMLXgVdFQgrjKpA+n4kSjIUOd5NXZ2kxADSykFbsHKFrRWC9FoBtNxq7SQudK
	wH9+DPtWLDSINpuNIbvyl3Pwm/8t6H4bcKzOec+TdHWXR5UL8Dsr7zcA1DgYOPZPYisZuESKxxz
	DgVn81maMUkOMbKyekeq81ZFJ9FV/lRhQULht/cMubRKdV4kqTcw43PI7PI6ry9NStrZV9Ewu+P
	u6yj+3lF2f2/Ha3WlKTKg8fbEPJEI1Is8KZXtSNi07GN/4/hbNRi4L4aGlj+wOTu5v3Df+r/Rul
	gQasNHtaAosw4nBSJLVNvBUgmO+4f7RcOo0NdeumdpU2kqymbqhQjsw0Vof8AflETGhp33RjQ7r
	DhzP+eiYWyiFLqrplM1CNi1QUoPx97SXG5n+ZHhJOnbk+WSQ59xxECT6JRPRgtlNNY6fJ6EZYQz
	BxORm64DJVfAXVy6yC4HHyH8ZxycMDcV9Bv8qyiYuwHfnqs77ruDyxZaMAetCe4jq5b2VgSFBn3
	CCi+wp3ebVt6vNLi6l3JN8n5sBcS2ovH6wE6S/3rFexvCgJ7KQ0hy9R3cS1CC7qD/WP2kPSlw1u
	GvB6anBs2sdfEJCR7f9sctOlx/woN4S5bvMVPPi8nv/DsYkm7P3GJS76g2PaCqCcoJAXmHN5/w=
	=
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr43673702c88.30.1796323291319;
        Thu, 03 Dec 2026 10:41:31 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm116212363c88.13.2026.12.03.10.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:41:30 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com,
	thierry.reding@kernel.org
Subject: Re: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:41:03 +0000
Message-ID: <20261203184103.6272-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <877bhrwtm3.wl-tiwai@suse.de>
References: <877bhrwtm3.wl-tiwai@suse.de>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
