Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928133;
	b=izyhzFaAL70nMUp4lB26Esx8EOWLcgXWh5VgA1LMpt03XkWM2oNJHzoHbBwtjIdNz85M
	 bnNYCyWFQocAgWPZbKZrrpu3v+nqGE7fJ+3vJdkL/76K0Y2Wn/KlnA4EYh9HJCWfJURYx
	 b34f3DQXHotkavW8g8G4tbIy7tB6v84cwqt+fnt4TKB9YTWYFVce4zXF9J6gJX9P8Hvde
	 VUKqaRwhSwYAnKRCjKWoTRAMn1bjmL+nnPYpgwkuMTEDigrxaCvH7Pick09J1FOtlphDN
	 EFQy6Srhs/Ed6Ln2OErS6isnDvSZrMUUpPVTEBUWYhNI5KysaYMWJDo1ZXAFHqjIbYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
	b=oW2uFH50YPJdXOxOKKNkZ4TbH7f34Tst6uirXSrR1ELVW1WpO07tcNfmGFUHPjMEFWqX
	 q0jAu9oRSdQu2Bv7DZJ5ECo1H+ZGVhigiw3I1E4rS/67GvjS1T/skBglSc3pO4EhisOoB
	 5ZG7fn7Pja1F8+e/fse5FyCE3EgH+hswHPD18tb3deTrLhY8giU/EbS1n7qLL3R6bAUz1
	 FbefG/CP04VvtgLxx7ptpkTnYqKHIe75rCAYmQ6WcC9QjEzrCL52F6cZH8R/s4qpaOj/K
	 2/CAv+FD6s48MZ/pb4kbOWrkuYfMY+u42u3RfSGBF5BJbxuGsYN1EEsyrUMEIPc/ZBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qq2WTSot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999D8606A337
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 999D8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qq2WTSot
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab5b0184aso1495128eec.0
        for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 00:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928132; cv=none;
        d=google.com; s=arc-20260327;
        b=KhezhtN5nfyFWIUOe1H/dZLDCoM9hTo2o8fKvlgKtIsyj77xeGfRC3BTW4zxtAtNNn
         mVk+eOlwvHkAYIgIskPee6LubWbsZpQCMxbW+BU/xbSZFkG03QJXwO1Ea56pjCbMx1IR
         l5LMsZONExASpobhal14UG1wsU1i9RUcZMzgsdywNxH1um/6KwYKhq+oBIcJHQnBi+5B
         /BmGrsFekjYQPt5QKa7/ehAcuHPE7l+X7aE3+I9vmqily/dd9cTe9AMIJ+IXXEIILcgV
         Rj/eno89si8CfHSBT1QlKdCWaWXXvjM7FlI+OCcjEiOQfHj6MJldsYm2W9t3zu4zsDqa
         ZTMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        fh=Q26O4OZJicWEaiEDgrM/QQ0PWe82odhDsSe6Djc3n6A=;
        b=QF1xQ9JsAeWi5WfiZXBAUdFSYsK8yQpYvHiJDjKqkDqc5IFzyU45/vXVZJqFrESp5z
         auTC2ssDZnvitahIBvyxlPyi4nsvsU5NyPmkMPQnR0iHhXxxqra/bj6fj8oom0YaLfzZ
         s+oEud7fmYwqB3Vm/2TVNb/AOf7xaS/1GJeNwoR04NSmaZ75yub+5bORkv4SxJmUhb/N
         NzsIZrbnqNY7v3PoCQw3Vt/pwkjgb6+grO6FVXm3j9fqo+tmw8ozTlQG1z0VNOOi1M+n
         Hsj9XbyEZL34xqT+PkhvcfRbybVGF3k0RUsueT6pQ97fP9kDZOul9MMZjiQKyUxewml4
         w9RQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928132; x=1798532932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        b=qq2WTSot1m/58zm995qRPo+JSJnpTx9TK4jP7SjFsI1MtRzadybWJo1cqoAL0b/0Ib
         /2KWtLCvdV3DoZpgxEb77vZLrCxQXZRWoLmt2n/aYMQOwp7eAPAZ2oMBDv6ejh5HgLDA
         JItRLqbdLfO+3pk8DyHus4XNvSE8T9A9FI8b/OFL+bF/YlVdYXY3jPoppwAhRwx9HheX
         cT8Nl+hQwxlJb7gMmyJa05tOL1qsyj79rlurxI3asnjYUW/OnWVFPJoDoIW58Os24XFX
         aVCsPuNeYqv5odvZn1F6JntwkRv1JS5nvocSOttDxI70Y3BR7+YQfHxjpV+bNs6nuf07
         wYgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928132; x=1798532932;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        b=m4iCDFJ3JkDHe5ZLsDbOuC7JPt0CS4UuyVf1v3FiryFmMz878kh+2/DIuMYg0J6RLF
         OXvUV0TjJZZPI+NiQPpdyo7702byGYfD6b03aqbJPZDfSYhga7piABJmIGDAg2RGOaSi
         cYVANHganBcnoZuv2s4H7YBF1CwWyLyhBA9vlgKh7KODkA2KRGQHSbHmCJoh1tqIw2Fd
         sCHb6VQ8+JwjbDNOeeOMcc7EyjhvCQUnhX7lteesP6K36VF+4yHgUZFYtr8ZrJxkT4t+
         70ufu6fRn0nA5f+XGVmvr4V1PXLpEv849gE0UkeLbKpi59Nzf0yh+mGswNk5hrGoZiZY
         gMuA==
X-Forwarded-Encrypted: i=1; AL+hErFgL5nfCeMnw3enqv240qumknLGt6AaWEFuWRw+Y+yKyPHD3FAX1q36RoCelSXT2iAsQlNBPNfj9R+IWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvT5DeSbUKBt9007AZIchZB8qTXxS5ElFO14dqN0HDPwRYtguX
	1NsgCMoZ6h8Cr1p5Zbch3ABx3N1nQJwm8bE/WFu2gmScg+UItfHpbYxU3Y8+ySScSphR676WhY1
	Kgd0YzAJNZjnjcnem4Di2lANZKEbznYI=
X-Gm-Gg: AZFdTZefRqaOe2KzhZbNHgerxhvcZYwB6k0Yqds6BCslCgnbpV6HBH0ii/buoyh5Mfk
	7LhZyHHnh/5Lyhvd2x/RzNpZKJWhM1Oqo2mpMjJRpxkarpMVwiYJQX/kx5UQ4J/VeCDiN1JbCNJ
	dteA7Xm+zXt5E4CWxj39pr07vrlUjmJChyVQVREE2q6Jl3y8H73WNTo6caeENCe4nIf1SkFNxab
	FI/HJ/Qr3b41hs7XS5fRDKscbQvSAa5NfSquZIZNUllW2EeTQwLmv7gpejdbETniErvOVl8s4gO
	9nzDmEVd/zKI9SgcsTEN7Y0AXNpktySEAOO/l40NbK2Eki23vC+Rqx7gwZ85Kq+mIMqxd0NhQkX
	cQnoofxTH330sXsdzhFoXQE03JWVVL2oHciWd5mSxbJVsu2cIGTTrDo5EqOc/YRh4AzjcY8tX8b
	WXKzPTFRUFishTldumcjD3D+KoooV1aYQau3ikYNdlBFZflnnif1w=
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38b182d3a6dmr1843736eec.17.1797928131208; Tue, 22 Dec 2026
 00:28:51 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:28:40 +0200
X-Gm-Features: Aa3M54rOQoWyV1HVUq48zgXEhfzzhedwz6XeC3IvGa81-l7iD0T2D8WZJTiTr2Q
Message-ID: <CAPVz0n3hJnDo62HhtyZ6qnvUuG5mAFV72MiaiJY3=tqpwvqkfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LG LH500WX1-SD03 is the 5" 720x1280 DSI panel of the NVIDIA SHIELD
> Portable. panel-simple only powers it up and relies on the bootloader
> setup, so the picture is smeared after a reset or power cycle.
>
> Add a dedicated MIPI-DSI driver with the init sequence from the NVIDIA
> downstream kernel, both supplies, and the reset line (requested as
> GPIOD_OUT_LOW in probe and pulsed in prepare).
>
> Remove the panel-simple entry, as the SHIELD Portable is its only user.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  drivers/gpu/drm/panel/Kconfig                  |  12 ++
>  drivers/gpu/drm/panel/Makefile                 |   1 +
>  drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c | 223 +++++++++++++++++++=
++++++
>  drivers/gpu/drm/panel/panel-simple.c           |  31 ----
>  4 files changed, 236 insertions(+), 31 deletions(-)
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
