Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611157;
	b=jnw8mSN9LMYWNKZApVQul0oCWsJIp4spmQ339ANgc/QoyK8oFBGPmTcLYGAh85KqVorB
	 MMrEOE8/grAIlRwMVAWNdUp1h2qCIts5lxbBPFNPmLPop5UexNtBEExFN//8YtiFyOYDc
	 jyVZYrAmTPCuUkzNnEnqXhu3Zi3V0pQCTFF9NqYPlonZ2+9znuD6BSxEF4eX2NVkzHQ80
	 QZ67nOaa+/JMHkrA2AluTv4RPNw/uf4AmQUru81vRRSRm7QrvvajP2KwjNQyZWHWrp0/m
	 XFvHBKYM7W5UshkjUi7MPS2e9tQY1hO9Djwnj0RWhSyFa0viRfuLNo9zelrw2BbzPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=h5Xtzg9IW2TRunGtMEg25JiT79Dmmq5intD8seIpzludmdRXcs6yZIPFy1zsoHa8mVj3
	 5whpqXW+a6HJ5DepCfdK5LjaXdbVAUpbjNxmvoJ9t2A+fFrlM/yjV1EVqUoFSnYJWg+3V
	 hDJMC+4mLgETixWiIcXZMDRGPbwuNHfnV53oHn+6U4ga0HI+O9JpPu8nE6y6pIKbYectd
	 Fm9jHw7EfCQ4LlASu3Hd0ZOH9jMDm+TNfmhwGiv3kAfMx4CbybHGPbyFnVCyfRFH5UpYl
	 S0jsv81Ygnq1eaMsfe1jXY7gw9t9qh6Cymf5RiVJW+Y4oFfjDrKKz7YmfUWsDIDv5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMeftSI;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0B8606A336
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHMeftSI
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1490454e87.1
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611153; x=1798215953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=xHMeftSI2Gs4YGL5L5E15iIKcgkaP8XUUWGSrnKN/yxbtv1RGyqd1TA+K3aIBstWcE
         qr2wvDnhOLufIDzPaJTh7SXIr5Mypyuap9eCCHnnCXGcq5sJlsUjHvlocv1T3UYwomFs
         z2DqG/tPFm02uA0M5p5HIiKi16IDG80rTe7wyxrzjTJpH1kcDfKxKOWmU6HA+eAKiX+O
         ehAByn5bsXEDtGPd2a6vB3OeIpoaCtZ6eTQmhDgE3TXxRIz8OXzPHUlky5IeXBjFh0WV
         rlFO+M+V7NUUcZn5LRta3VkLr2OGLoRCpzUM4Q8m0A4tAO+gdSMsQiYKMCieblPqoJhT
         Bq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611153; x=1798215953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=0atADET5bC5Vw1ZAtRwHzr37/MxMMbEyiGZDG5qqJ8mk3EJCTH0oiHJNWuExAI6cQq
         mPZcG4xR8dC94KGxeobWaydxPjL5AkuNfvTbkn6QAe3g0eN5j+6XHlQC4fHsQvPx1I7F
         nTssKEKL7dADUTsTNho/zGUcWavkzTcaKWbQMUBmEvjDgV3vCUy6fUvEjnwEHMxiylIt
         H8oHCSZ3hJTHbfJeGWQnWwNYynoAJvyO3yhWofy917Bk5Wml15NtJzsuW/Z/2Kh2ksFq
         cV5BRQOV+6QvvdXExFaJdu/bnNtjmYJYm0zl0VhfLm2scUhll2v1c6gjv+59wqQbxo+T
         /KYQ==
X-Forwarded-Encrypted: i=1; AL+hErHcHK+Liq7Mt4TdpFLZtij6xyqHbKHMfe3nQvqTp7mlfkWey1EdHP3Tczk8vjVlU4dO9eRa3TzD/jmbpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsi/Fgj0VQna8M5lkp7wRlKq/vVrs1Ww5XPWdsFErp445lYDjD
	tDbiMy/bRv7vDM8QJTHZyDtdQlFU9HoI7IVhdaRFASA8O401U6xSTv9Y
X-Gm-Gg: AZFdTZd7Izadl9TuUpJTeYPUuNWH5s2w1zuW/6iXg8sk0AMCtF0a5dU9Nh4s5HQsGtZ
	Gx2KjKGPKYXvo3S3V9IV+V0lX29JqhtFPHEcoLPD/s1bMMsokUw8idAciOhwmudsebmRYhcqG8q
	kBemh22GVtmCJbNt9KrHJ0GCNXVBeD0aj4rrWnLhMQc6zmPbA86iy28juM6aAT7yMbP6hxbXOAv
	pMOiTyT6u7/FcZ0LFXUb9tIva+3Y+Vg78W/JW4PwkfWgcRlnb141W0I1OoOJVz82TJK3EU/GTN9
	s4xwboI7ZSlB8COiKkwBgRmsJB+IzEayPnA8ZpxiMBOb4HQOXidmN6wpzUvWw95A7R5QbWxKD60
	vmxnzbs/Xz43OEv0b5m1+Q4NOsWfVvqwNgck5NzTNCGtCfbQHFuZhGBMuuYggvM1ZkMuVCJtrkD
	dndw5JB+ckL8bNaS+lv/YjzMgnYm1FijyAiT/wXVNZ/MZUrDkoy2Y2CT+d4Yun/5S0vwnrRmtoq
	zy2WafSSWA13tkAVGkMpxKQ7RL5q9J8SmhN7/XaG1yZrSncqzrJONTBdcOGTY3wlOmlB4tIeNQj
	LVUg32Cm0JegwHzhmvTtoVGSB0n2QNDl7Xi+IN52i171+ZTZiJg3+SjmxawANVZQjzXOiJLpqYg
	OjcxDu600hR1vnqsSskpGaUy+Okm7nwo=
X-Received: by 2002:ac2:4e05:0:b0:5c3:3aba:ef1f with SMTP id 2adb3069b0e04-5c56cdd94acmr735838e87.48.1797611153391;
        Fri, 18 Dec 2026 08:25:53 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:51 -0800 (PST)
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
Subject: [PATCH v12 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Fri, 18 Dec 2026 18:25:01 +0200
Message-ID: <20261218162507.144870-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

