Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611168;
	b=1TdzbDBuI7UmCjX0u/kQrUfjUDw8/06SIqpRC2o8xXcNuv99fTD9pxXZUkHm1TQzwBfJ
	 +z2QNpyLV+oRssQYjilPDrpy1sV2iA3pz7tOg3iYypMVeLsHeCWxg7+IshXQMA3vtOmDL
	 glHlK/dxhX77kTEfftvVhDMuw3ClGoPaMsRTdARfdWz0oJyyWd62Pmk2vzAptTiJWErNv
	 k1FT2ScKLH/VANAOVBc8Rer1NxlgY6Csjgd3Nwlnp53kcRJ26THKqNGsJuNMk0wJ0P3s6
	 qtMEFxJVWXnHis/NzNQNir0SfJTczRl4raWzbZLGLdINgJBepYB18oDZVK8H4R+2ayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
	b=xgfrmfFUOzDPpHxFRG93EMcJdwW0uad1aFUZ3UxS9A8AkMCwFsGiDjTOGgY4VC6lCeW1
	 JbXVhGBl/bzSro7Jf0Zm+b1ipNb58etQjkr2hPLZ7OPNhSH5R8jQtFOjx+KcIDNwaiCGd
	 DVmoiC7v/PyOSV0zDmZI13mHUBXDph1y8b9dGC6CHRiJCjCzLaUk6cDyCUltX33JBaA0t
	 fDSB5FszgFl7daNoVWtsmy2z4HJkADwKyPsXuH1WL4gW6v1jWvOBv2MgYghXoM89PmZry
	 TZh9TssfQUmdixzVy5V40vvRCCMD4XThBACsOYi5l2BsJi2H8t4NgUuvKp2GS1PDFsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTMPfcdQ;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF91D606A6AF
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF91D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTMPfcdQ
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bd7eed7e58so4000881fa.1
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611166; x=1798215966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
        b=hTMPfcdQXssaB7r6eofvBa+isSJTL+iYc/Ds3kwTKfNAlp9AWjpDJ2J9OlyrtGmwXI
         8U4+5N8W/LroiLHc7QsOX7mLcOZmcGJI58kDfOzTPWv6QtQaDO85nh9ga2r2r3L96wy0
         WrpHQcX2jIpoE9lBdPdGUV02y/HS5x+mxU8bNdLmO7MMfzqF4RyStBCi7dPriXVPJ/Xn
         3MhQfmDGy8sDz1MyFQ4Mezi62pvFXWcaHJmrVo9nXTTtwv/sWU4H41CXZOQKBHPBIfUA
         SRnci0GA8lsvqN4cktuaAgH9b0x9A3gfuvju76lKXDsS+B1N++rKW3+Ukw1Iqy5TvQ+t
         56Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611166; x=1798215966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
        b=PuYslns/HFYjQIUitnENqWkwv212E5z8A29yjm4zHLlukA0KV0waJTkCkzkdT2NVOJ
         49Vu6jpK5qmDpXuttF3oM6RiHP+BawDpA4tQ/v48gbmztfoQFWEAC4kQAHwQ/uh/hQ11
         4F7aOt8G1f4Ph/dvlo22TFloX1FwaKTHagwBvGoWdH3xsUsrXhap3XDNgwaRjLJ/lFmV
         zWV3Wo3B1VUkK16C1j/OGOapgkBBePg8/ucT7y7D844hVYg/52w1tSywmGy3FuAxKR/F
         oMix6/Nxsvnd3ALN6vY7AvDng0DYHufsM27OTJFc3cd/K5ZNAN+eqX/AE1BgY7Kb3ncF
         8FRw==
X-Forwarded-Encrypted: i=1; AL+hErHDb50X5B3PSXP3Gms0LQSsgV+94A1gEBtHrECdSPVEhJyorBQBRdy5zCeR9HQcDjioIhpgyclc1rc6Yg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3GTgdctmTwiz4VpawRlEhH40yxs0rCYU8p09KU325hqr5yqyu
	2GrWFLd4sZKuOn/f49mVK2xcTO79TGJCO+Y7RPRVZuiRG7Woq0AVPj9j
X-Gm-Gg: AZFdTZdOTspOdfKQvGyewN+K14h35zgGf12VaHA5wLVOnhv8tOStT/+t0aLiiK5Ftjg
	/9IdBv+YcesSbmP6tVl/pVtAUyx+MYzMnFavrmz1UOSIVu4Axc2CrA279HdohxoN5QNe3ZunWb2
	msqPxkZs0z7oUSUAGwBwWSdhYTsSfz3jTW8hT/I+aw9LbmSGc7DFCPUCDLsnrYj4mKj0TdMz3u4
	4+H04LQh5446g9mTRuXo7pha5KFfHy9HYh8UyLNpwNyLQf/VuEXMmEZ7LHA5KfEf7vzyhYn2ubB
	+7GBKuxNevNFdv9Z9NU6GyBfAZDBNbhAkaRizDPU9ry1v2tH/+aLsLBNUd/WrvWwrwzbzFyx0R4
	/5kvh7w1mxiuNFcd/9Bhzoy1DNTDIPEnsyDf3Jec05yWsVvZin9fX6D+fyK+U6UpsXBBAke7Uqc
	qka0L7JVODMeILFDXbCdfjWxrfP6XqPN61q1vA9ZdEcUCe0G7OJmwW3HmKn2fOm828BkqXOd4O7
	DFN9dpiMcN0/LReAijuUT2RNpVfHK9FKSTp7tTRmHPePQlkIE33gZKWGfIwZ9sjMF3Ix57QACZJ
	uoRH2RrQRiEREHkF/COJxp9BqORtnlHfYOKodD8iihjzhO88Dpdf+aJlNtn2U9CyppGQquiKYM6
	0UrLB1Wp0VNBZDLNnuMLu3usic3aSsLo=
X-Received: by 2002:a05:651c:3135:b0:3ac:a2b0:ac56 with SMTP id 38308e7fff4ca-3bcdf897114mr8122541fa.29.1797611166042;
        Fri, 18 Dec 2026 08:26:06 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:26:05 -0800 (PST)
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
Subject: [PATCH v12 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Fri, 18 Dec 2026 18:25:06 +0200
Message-ID: <20261218162507.144870-13-clamor95@gmail.com>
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
index 0000000000000..e657c9eb3b744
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
+                endpoint {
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

