Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436246;
	b=NUkBvGvO7Zb9NB6mKND92CqAFjZyl+863ZQPDPbSUL3YCQ7p1ADsjYH1xi1K2XsQKpIz
	 JGZJxpTcnQYWR4oNsfaLTTaMaeaJtew/zIjm1IGHhadWTdcWIi1hea5FuO0iDceopoVaI
	 uEncXcL+MRY88JUXlG2RhcTlt9KQdyIvUQkh1aSZ4xMhzDtt6fZbqVfixckjT5pKjILlq
	 vS2Lf30LcnnpSFaf5FHLaSWnKcN6LKW/QyNzed3hwB3rF6E5nCuX+QQNoBuiotzVYd5ZN
	 HdvatfcBGIwWe3wbjm0AqghH+zVPzCO60HYifOcYzXUDJQlPdMSoH39WJkx9QGWjefw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
	b=i7cgHaBuflavnJmzFnsdme81xpvcpA+ZhQc+aDt40tQ7FK444Spo2A7XLnim66cwsTs+
	 u6bn58a0bzc3yhzM1kIYbP8rACT8JyJF9KsmA+09uWQ9cF7Qjzo0d3EMRNL+oHvICNlwI
	 SNJiVGT22r033qhtl/T5lB+uzOuwJ+0v8QegszdNfvrAQrsGsOX/Y7L7teNrZbYFg4Qmf
	 ZvFqqZewsTQXV5LYe6cWKF6jxml28XzV2QZdE6647c3WXaKZW/EvlBvm/C02s8tsKyJA7
	 55ryWk30vurAS1jqX26caajaUmwRoJ//fxtefK0Fbj0tjlWcF41vCN8BQ4Od9gq5ArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rdt9uTSg;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B828960A3806
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B828960A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rdt9uTSg
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso20730051fa.2
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436244; x=1798041044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
        b=Rdt9uTSgMqGmFPuaBCREn/H2C7AuaLx/EGj9k8U1hOVioE8aJsNKxoE1mTQ/8jbPK2
         5Jj6Liyv+OHoiL3nTcB59vRa138zbEth9i9bRX5PPfFMLyqPmy3PC9cQLBzPZK7SJsW/
         3kxVkeUe+bc1Uxgnie/HsGDCzJrYkT7Na2LCXj6QwjWz9V0BvBW+F1Ja3oK+E50mMZLF
         VDOdAzSepXQQqbZErP69IGyboa+XPvDCmVkR3FFBta5VnP2PP5YhwnwFDz55bM0HzoR8
         aI+03v0MF293xZjAFtydTjlUsD33Ayo+tuqOaxr/GBXmEV2EOGnRPClYsi0JhNOS6VGE
         YjDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436244; x=1798041044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
        b=VUNTLaKyCaRGWKCU82G2BXE4lGgVUR1Wfm8vB/X5c7fUeiXV5INgxhDFsOm8Kn4p4u
         UX8MhVFpjelaznunmxPa23MgPkwWZQiZywYMsvl0WwkaA7US/DlX9b39UNYVRtB8sexK
         +8eZCVYAlqtQdRjlSIoe+a+vhKzjSwtfRVCk112+38Q9sQh0RHz9o5YAjV0hfTGEo7Sj
         WnVn/Uk+PDKfgSSvCq8sPLQC24ntitvutVRF317Csz6Ja6y2gIe2ouXBLhtZeHAj8okI
         jgL3VcBcW+XW3laTkuXxrpCDTpwKant9hDTclc/+NNibdY5DvntcOLsOlj1nD5RHy1Nr
         Z8+Q==
X-Forwarded-Encrypted: i=1; AL+hErGUuujM4bmC/ZJxRb9da4yjWWSc+6lj0VErG+yS42XbP7yKvcNm8qHjcSYCpHBaaavFoTyxZ3A5x04D+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTGQzc7LiSqfoOiOq+9qIe4Sj1UYSGqEA1Sflz1KQFD8gE+FaH
	jiVTiA7rFsySs2sAXyWqofU7jdD1F9gODtj+ms64YsnFVoOxhf1RQ1Cy
X-Gm-Gg: AZFdTZeD0jtC3mK/mhclyZ4r3ogclDhRO5dOhwg3N51DkoiQaMTq/OsKegB0xhgkrkr
	+ExRZuWU/2fGGNiIB0585aNORGlbLa77u9/filVN9sLr6Oa+P37oPg2tNAa5Fy2N3J7pGbPNXAD
	jXAJoOxrpx6JJyYj3HicpcqiEj3HI4Iv6vp6Rj0EkTRcUbXxJcj369bs/EzI5OLK0cF91FYIaLC
	5rZeKgJ5jok/c4lhy4sgYvJjVskfyq5DA3vfK0+1OtLBKR37oy4N9zfUd7JhK1ggWzX9oTPUQ9U
	Qh1LVy3JoEx4qoYNa++2rZAXklJz6+6/ZhmPvpDL/eONwJSOylB1J0NHaOAfPJt/WGher3T6cAk
	dset+1jtlmn2DPli9TM3rl4K8/OdgsqsViDsdzDJSoa+bkqANgnP/tkmjcryCfTe+LEMB87FbLZ
	r3o5dxY3wh06JrID3JS6wmSmdZqI8RAWsnQ+/kfl5zwXLQcHyVKNpEacB/I+NRUVNhKhy8NGT7s
	JO0QFb9L8btok1f7k5ka8bMxZ5XnLCEXT3UeUvkEzqVB5PPQ2ESKvF5KCGtOXi6+NVPappFhAeK
	3o435X9i26ZoXeHtb+VKpZImMuvHY5yiFtmK+9zWe/YKIHfBmHzMYLZU0Xs5i3/keSp9bOjwSvd
	lPI4urtaMyLeXnZEGJNx1DjvRYvwkDG8=
X-Received: by 2002:a05:6512:b92:b0:5c5:4a98:6b6a with SMTP id 2adb3069b0e04-5c54dbc1eabmr787627e87.8.1797436243786;
        Wed, 16 Dec 2026 07:50:43 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:41 -0800 (PST)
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
Subject: [PATCH v11 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Wed, 16 Dec 2026 17:49:55 +0200
Message-ID: <20261216154956.405944-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Document 8-bit CPU parallel MIPI DBI Type B interface provided by
Tegra20/30 SoCs display controller.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 97 +++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      | 15 +++
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..fff34e58756f2
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nvidia Tegra Display Controller based MIPI DBI Type B interface
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+description: The display controller in Tegra20/30 SoCs features an
+  8-bit SPI interface that closely resembles the MIPI DBI Type B
+  protocol and is referred to as '8-bit CPU'. Each display controller
+  provides two such interfaces, which can be used to send MIPI DCS
+  commands to initialize and control the panel while image data is
+  transmitted via 16/18/24-line RGB.
+
+properties:
+  nvidia,interface:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Number of DBI interface used, 0 - primary, 1 - secondary. If
+      property is not set, primary will be used.
+    enum: [ 0, 1 ]
+
+  panel:
+    type: object
+    description: Node of supported panel driven by the bridge.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for RGB input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for DBI output (panel or connector).
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - panel
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dbi {
+        nvidia,interface = <0>;
+
+        panel {
+            compatible = "hit,tx10d07vm0baa";
+
+            reset-gpios = <&gpio 175 GPIO_ACTIVE_LOW>;
+
+            avci-supply = <&vcc_2v8_lcd>;
+            iovcc-supply = <&iovcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+
+            port {
+                panel_input: endpoint {
+                    remote-endpoint = <&bridge_output>;
+                };
+            };
+        };
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                bridge_input: endpoint {
+                    remote-endpoint = <&dpi_output>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                bridge_output: endpoint {
+                    remote-endpoint = <&panel_input>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 77ed36ae881f8..f0609624e2fd9 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     description: Each display controller node has a child node that represents the
       RGB output associated with the controller.
@@ -170,6 +173,18 @@ allOf:
             - const: wind
             - const: wint
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nvidia,tegra114-dc
+              - nvidia,tegra124-dc
+              - nvidia,tegra210-dc
+    then:
+      properties:
+        dbi: false
+
 additionalProperties: false
 
 required:
-- 
2.53.0

