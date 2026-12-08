Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733721;
	b=Z8ZmssWq2piIzjI1Ayj5DC7afyXZ8nbNvbKkirsl2scjo0cFJ8Tq12tPAA2CrN7wUHWU
	 mM506501VnMm13z9b3HmipUgMYiYr8YH5KncHplZVerIMDZfcqdOoLzgSGQx/qLA2gGso
	 5yrUbpVoMhzU8AK13QNC84dhoXQcWam/pOmr29Lqt+DgL7bUHYS9VVUrgJxIX1q2yeyo8
	 sIorXnDFQkHbiBF1qYy9ziMK4pmXXz1GG8HkNNCy+mbDeEqyIX6J80HZl+vk4EK3x6GnD
	 vQE70oNHQ1/+zG7sNBenn/I9gqDOCaOR2jgtjmhU3qrbhm6OwZtkXPLAEZAjz6Y1bCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=T/gRSNcPgci3NW+MJiihEWwpWz+luEDNJQGCdy+5D1nD9ULFrCIBsWR4jYAUwK+GrnoH
	 Oe9kfKKYPfjM1GFG4qzjLbYTGnbWxACBtKJ8AjGur+uoQVTyE7AUK2Oem96+Cz5jCB4y2
	 33XZlxT0+vxdCk9gSVCGgTYSYprIkRI2zDYvp4DdFSTLMiW/hinC5JjMnXjYRnm3vXM9H
	 Au8TRLiMf6966HF0eano3l6X8zNTRx714RBohG/N8XyQoEVilGPROBlq/sI+KXvsrQ9L1
	 7A+tz6RMaX73TIWhF9wHQReSJE1uLVV7/DTs+SNC+EzmqiGr57Db1XjuSdrpdUyj/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZV4WFb;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6AD606A697
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6AD606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZV4WFb
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c54f99933e8so425931866b.0
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733720; x=1797338520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=SnZV4WFb7l2eMmWH/uPTkGAmLBFhollFm0LLPvuO60gMQKQaLdsHh9q7b3B6NTdc2/
         EaShfKP9X7AXxqARPuxznz2wy1CLTN2ct+agLDbSH+6h+ek1ILxBX60J73SkFO78vitW
         Fo9frlm1iLecMfUrHr2Oy30e1wtcKLgfjzW2d58Xlf7uxg4MwcLHHsvT2F+D/Vs7GDOn
         nlNCw+Fd82rqj3fMoDB0gQd8dVaJ3A+dKNNreNfZSO47zmvZWK3RM+kg4YE5y23G5ISh
         uB17YIsq7jbO2H9UNoQBG4AcnP73OKkS6Sf/xAVBSW27qBcej4wm+pD+gka4PuwdcJw9
         2GZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733720; x=1797338520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=H+2vAaf2leTGahb3p47SjS2CgC1z6DcyuBF4Io9XTsEtOsxHhf1jWTZkvmYwHU8IW5
         AAN3MtZe7OfPrPlsf+V+DKbN/050Qeh/f7JRS1kQrSp/1bY1oYyOs1GTuFMcXymWIE0m
         y9HS+Z8wkZaOvSoJ+JjjZut1U6r8lJ2oehuUGyTaRCCKf0D+E/NwJ/aBd7k88PRCaaOA
         bmyYeMgsFDHF8Q9WVfRPRwvNUx78HE5RiMhGlDCMV/uXX+3OgIP/s99zbsXiUrutaLWB
         8CgPj5xPx3Z3j4WRiuixCYxHVGbI+KXQfAaHM0Qcch67Ckf5NCgMkZUVBP5GJ6NU4O4i
         2Fag==
X-Forwarded-Encrypted: i=1; AL+hErF+ClHTjXqEvSZhsPVbkY1dKkhKoSBcuhkVPVjYUHf4+5Ms9+nk+jByeqBYoQdYnUXxIV8b+QxSThwJaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHugusQxEoUNx3yTEVyIWMfO8ljDuWTq/6WO8U/6w8dTuTc9Bzz
	943f0Z6b9nGum0c9POy9xwOj75d2SLPJZt5B07FkBMCf7yoU73cssGQC
X-Gm-Gg: AZFdTZfE1xIl2biFR+/yzCAnMNx+KmpJ/yEUhqNuT6RpxE9Uq2uXrbbEeMMkbmwdxcJ
	blBzH3C1xw4QBQ96AmaLf2zkNasmvD1wjpk8wAqS5DG70xX4fyntJCB5ceSNSjUNlSQFeTpM9iE
	/dMc9nOkIPQDZ2O9FAg0S/+fcZKmuzce33Am3v2UJspB42OnwK8cmm6ikmM0NbHV8saA+50W2WL
	3f+a2GNf7ONLzRi1iNX4Wt+4/uSPCULss2pg9tE9sJVbkXcxtWRxjPR6OmpVRzQDOBHYGQFwGNY
	qjeRbeqH/MhXuZpFY+rPCc1FdYjGErte4J3kO5jmXkS+dbJsdoe8D6rcYrWz7FGeuVFePp8ZsqV
	ZULvnnU9xVgSIonq6JL1R1QeBpJKsylAcj9IfAecXuzo6z42Qz38XnQ0/xJTs67Fz4bKPp26rCg
	gBkq/qUiqD5xIs6lptPcuzHPlkYe41yGjMW8DyL/65M9aoz7/nxute6tMXzBuhqO896YZ2DAE/k
	bgZPHbLOs7pD3uXZ2HXpLUvyiiHeLjrtXcOev+W9G94qP5ORaqAg61Uwdp0P/G1TbWsSiTOWPI4
	+x8ILstY4PNC42KzIo87HTxNQRiW2i2Er58etav2XvJwlnBNVXb+NRKw5vgqhY8Y6k25mMnlrg5
	FIgMP/Mwjfw==
X-Received: by 2002:a17:906:d555:b0:c46:d493:501a with SMTP id a640c23a62f3a-c52621f7019mr860964766b.22.1796733719334;
        Tue, 08 Dec 2026 04:41:59 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:58 -0800 (PST)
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
Subject: [PATCH v10 07/12] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Tue,  8 Dec 2026 14:41:36 +0200
Message-ID: <20261208124141.181932-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

