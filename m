Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038953;
	b=BEA0D0XESFTq1VXtaDaBTKBHQPc73Khg778U55dSKRF5eqrELgbc1JxtoNbw6lD0gSUm
	 0mEpdzX0fczK9lT2IMnNjMwQuyBxsJsnECa4te/PEiR45s01sC43ecYXISSx9og2y6CtF
	 Y4rB+G0JHmnzDuw7V7125qK8ryxH8TPky8Li4DeKJ1HdZR3Q0nGkbFJkLUKuhJqDWSCxS
	 /GrVMty1tH689vzzTIXPfR5B04qFysBYvOubScPSB7XLXhMG8BSkc06dy1lDAi/nseE+B
	 m5PWFDbW1v8zg1O+k+iK0vwlCt1+uOUhGhkDmcjXBbBfVaqa7HA8A0pFwEUfSAMqbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
	b=sJyc6Ll+Pb4yFrdVgYKV1eU2mEMNNzfo+5DsOrTDCDTKeq64X83Rcfynktp7vdObKSdd
	 3k6aqLZnCPbMjBw/8pxHlm92mAfZjEaFGFMIUFEzQLhMT8iTPz6tA3Kbhs/ohad3hLCwI
	 smX2EZ+obVTLKAiIInJDFOnONh+gGig0QxQjDHVRac1uL70Xhm9AHMNUxiYPA/e9RE9dI
	 MS/GQivZW+uuGN1JfTjWCATNfehiNjDgcgYGifRT448ohNRylwmgsKSQ1/eAbC5J8AfAE
	 ds3wG39G4Q8xIx6I390D/VmHPr7iCS+4+gwSYNJ8UYkR49XXKDnw9QdnFH5Dh8vjh0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2XD/TMo";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4527606A68B
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4527606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2XD/TMo
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51d158acc6so467543666b.0
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038951; x=1796643751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
        b=f2XD/TMoQBpoaZJyn7NnPTpuCw4WnyM9/Dg40TA6+GNtmeeqqvo5dvKinAce79zZS+
         o8f2XFMo8v56IcJ8YXeOE3MPr7vlWGs4dVDCYtPA+tJeoA7SOG5ROrqPLwC0reFKrPKn
         nKsXHpV0v6Koj4262RiphU7chI9SUSRVlEysarl6gnFoDCZcUvQKGkStu74baLoAfrqr
         Cks/Rvb1aDEIrhoeMyKcLJxfZipbFUcw/wwwjZUy0HhJGjjAIjIdUUPqKfrRj1jv/89/
         C11YlOkuNSAaoYeVbD9H0kk9xyvY4uSSoNDxxqLCVtRfHH3sYRG7fnCmd3NM5zfwREX9
         i7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038951; x=1796643751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
        b=JyyK3kE58IXI4FEnlnkShKJUzn3g49S3hmXOUwrXLs/pHPRGkwVH2kpm1O5K9lZOxv
         7KA+AH8YUgfKrhFmzqNoVVOOSNEO1DMZJ7ix6HpFzTjUdqEs2DwwjOkJiUmYCqNP1Gzg
         iz+zfNuwWgrK5yCPhqyoHN67neK5QbgGr9XkwbCPVmCZ3ajUEq4quJ3gSjsdWKjAa80A
         0V8EsuT7FUCldRMZ5BSYmdfEqLICv7lZU2ujoKBE4BJ7KE3mV3G0sf6pyht40cxfLh3/
         DP5NBKtdsxxzifYsXSSuWjPxW7fN5czbFW4aThpPuJzuCMwsBofDggprMjgVAnEAvoP9
         ktTQ==
X-Forwarded-Encrypted: i=1; AL+hErHcR24396y2hiaZiq0HHO9wGKOhya+7oUEKjLoRDqrsLi70sV57LEyDx6qRsi4ieY7Z8pDCBPe9HGy/XA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9CfNth8rW9ANrl8b2B7jrtyw3+CQ+/iv9bt3ievZiEw2+oHIi0
	mCYeIp/LlWOTWDReGhC+P40k78dtVWoL57mXOH79y+hAPtWpMB8uHOkA
X-Gm-Gg: AZFdTZePOgth/uyUluTaVXOIdbPwjP9S1zSaYZXo0KkZOmVhgp3OUk8yOdqEfkHLCTt
	WGy+gfKNwmx62LMNh73kUFjAOJRNuh0sYHYxit/fDq8TcroHUxkRFYYysLdNlbV75FvvEkUht89
	kye0batMFFLzXxNyp0C7hqv7moAlLxjxM3sJHTWhVnnALbwxk04D/Tv5FwAHpgwQY1sMOR5Ghz0
	/1w9BLKxy6pwJgIdQeEgvp/oN9prn7eWe9GYsBsDXlJo2U4BqQPBhku6VeCBKsTSxPwY5QsaO9+
	fUIpwjmBg3BR/CambQ1vyq/h3bvu6oogSflJGSzgGjMixfKXyuvc7bBDW5jvXxLsRleWeoo5wjP
	uHfqGjtcHjSkPGZ9Unmq5mZVTwzGkNqNVg7Y53v4OATW3l3pN3qvPJrfua7uX8VbvcledsjDMGd
	NXlJkSLHSjzTbhHtvrlw0vu4AavzqQg/HCy24sGp0RWhZXy2EmTBNHpXJR0AsDvOUhhSbMSSnuv
	LHdu3KzjpGZPNyh9+2zPGBZVw2AQOovYoiLekErSpJrYCgJGaB+Ryk4b9VjNK0eK3l8pHCcC3Mh
	jrcFOf1Eq+mTU6Du4JiTQvH9mw7sozJBKntSlIZLUTkD89qYYiJOTIfOvdqrcikMI7AR/ZywtYo
	AxSDBlndwRg==
X-Received: by 2002:a17:906:365a:b0:c46:50c6:f737 with SMTP id a640c23a62f3a-c513a88d971mr2121266466b.31.1796038951192;
        Mon, 30 Nov 2026 03:42:31 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:30 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 10/13] dt-bindings: display: tegra: Document nvidia,contiguous-rgb-pins property
Date: Mon, 30 Nov 2026 13:41:51 +0200
Message-ID: <20261130114155.72920-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Document nvidia,contiguous-rgb-pins, which describes the type of panel
wiring used for RGB.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 69be95afd5627..4d14fae3d606a 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -127,6 +127,18 @@ allOf:
               $ref: /schemas/types.yaml#/definitions/phandle
               description: phandle of a display panel
 
+            nvidia,contiguous-rgb-pins:
+              type: boolean
+              description: |
+                Type of panel wiring used on the board.
+
+                Default is MSB, which corresponds to:
+                LD[23:0] = {R[1:0], G[1:0], B[1:0],
+                            R[7:2], G[7:2], B[7:2]}
+
+                If the property is set, corresponds to LSB:
+                LD[23:0] = {R[7:0], G[7:0], B[7:0]}
+
   - if:
       properties:
         compatible:
-- 
2.53.0

