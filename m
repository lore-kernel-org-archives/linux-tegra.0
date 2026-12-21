Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875646;
	b=IsBgnHbHoQxWRNC+UM2TKMkT8XdKEyChHeHDTZlpVzpUZHQaHON/SnZaXNKpc1YxNJPR
	 QAwsrIAxWFooQNLb9gjuwND1zR7//heVuYp2nU/F3aA4RImgpRwwNa6bRiNGolDdQGi85
	 flgJrMqXudHLdGUzYFm8RclptRkr8pH2Xp6kFpih+myCNIC9MRxxr49ubE5c/YLT+E8H7
	 HqNwq921LCzt5p4fxlw/pZD6vHm56RKAHa8sZFF8d/q7nbaYVrhZvPrwTMgQcMiM75dRM
	 dXde9h5XW/T+A27n1JI3Kys2B+Yb0xtKc8RT7RGpsrkgDtE81Fve2jCHbQhHzV7+/Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v+ECgjH2SdaqAxNB2CL/y9bWXUpjLI5RdUsku2zE7oY=;
	b=OCPyK4toLeRfEiR498ywqOiVcSZbzRksCpj8JN59Aqxz2hAhB1Uo5ZATgoUFm/pmRhK2
	 roaZWYwd5pwg9PKc+/lmlJz2XWr/eAh6QRZIj+WvSIZ6IEmy9X5VqK2YdPv/vXVSng44P
	 L4BCrh4ma35SAD9FYNEOeo8MvnuFk9k14TuffyOfzHI26b3s8PEiitG5M5P1zTiQqcb56
	 5oufc4E6hRfG7t1Itu2TGnUAUWY0pRfUHhfp0f8ibl1q+FApqmmUrlfiXKj3K55nWtscG
	 ahUtujQfvJOdlxGt0P1CB2/dGa4PsTNQNuK6uZqMD9I4cW3wk0bhSD8gPWj+VxZVTgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPlIdBqM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6842A606BA5C;
	Mon, 21 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPlIdBqM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797875646;
	b=ifTui0r1rhJdz7K4efx6C1niwDDVtGm/MnNFS3JbSsee5/aJ6Us5Qya6FRiKwhMOOqkn
	 D1+14gGAGYHELoBSCA4j32/2axkn7Dp6/zRWS322mwWUtaY1qlMZ2JQ9sip2keFbVFdLD
	 EwjvnNqGdgf3+Ua2uH+2DQJYlEFh64I/IhnneYbfKzpkEGhkzSFf+/3lELZKbHBYCfTG8
	 WOIZdfkQ43bcpJMqi8bobVtOBKZuDlH1roEMWYOswKOjXBxIjcEzh5821u7lF6TsKeTcT
	 Sg+2oWTVUo9BrVz3VxG+8vNK056bP5/AebmlKHB0gfyAOPP8k+S/dilCsPkhp/kJBLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797875646;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v+ECgjH2SdaqAxNB2CL/y9bWXUpjLI5RdUsku2zE7oY=;
	b=pifoGdI7EhfFzmbqTm4ADVSFl8oEYGokRa9YajSQ92uuNXZzxCHmFLbIu8vZpEk1JVgN
	 xaX7Jksl49/+kC2LxzEoKrub3jC+jzz8YSW6UMWgvCfCYS3S8kmh9Fq5osC2TaFbBs+83
	 IsI/E4VxDWbTovxiQss/x2+3kFB/XcIIowTRdkiXQ4nk7aF+kYxXxVHJBDG33nGGcfG97
	 LxwcdE4XpiooZvvitlbiDilmEDkkngUqHn5L7LBDXkiHt3HPDBhwiKhj1H1J4SrjKkLSo
	 WTH9VLoU03Xq0adYFK4gbh6fw0lkskeHZE53D6qN39kD6RlHtkPf7gD5FuZqq3pntVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A0041F000DE;
	Mon, 21 Dec 2026 17:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875646;
	bh=v+ECgjH2SdaqAxNB2CL/y9bWXUpjLI5RdUsku2zE7oY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GPlIdBqM4v6Cuq/bqLsLhkh2YmTQKiNU5PDW2Z3tbn/dxIhP+hvvkRNya5QClvUjm
	 +mb4qpf9nZnvOAnstxJ8pC9fbjkjo1JuhUAbnjzSal6hGKkQlPE4fIh6lR2xedpWRC
	 YsWjPKsDzes/OmqmVCYOxnemYqbfko9tiXR3Dc8p1ULXjkbEpJcSacaZ3KYQcoUlUJ
	 0+DqTT8OOOqBRBVMpXReCOhqihcW6JZQwjrkArqzeILVzlEToXhoi6PNyMjJzx1q7M
	 zLg65dZNCvnHbSqKHNvGmDx5MGrFeDJotRYlUxnGTOybOJxY3y1woXsNL9SUKfsfnB
	 NVn30qAlBvRiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB41D563DA;
	Mon, 21 Dec 2026 17:54:04 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 00:54:04 +0700
Subject: [PATCH v2 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797875643; l=2930;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=72QIE+AMrMAWyk2lXvXmxknHfKQAPALNIJ/b5PznC7g=;
 b=+GoW2WdMeTypRZcK2gwqhjIcgFAcvpz2jZaxA05Pd/0iLiq2hdXpnxuv38zvLg9yi7Y9Q+sIO
 NnHcF+Px7ZzBKef5dPDChqL8nw+nG7gU7ObIzOCAhEKMKvk1Uj0wvPa
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 8bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The LG LH500WX1-SD03 is documented as a simple DSI panel, but it needs
an init sequence, a reset line and two supplies. Give it its own schema.

power-supply becomes vdd-supply (2.8 V) and vcc-supply (1.8 V). The
only user is the NVIDIA SHIELD Portable, updated in this series.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 .../bindings/display/panel/lg,lh500wx1-sd03.yaml   | 66 ++++++++++++++++++++++
 .../bindings/display/panel/panel-simple-dsi.yaml   |  2 -
 2 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.yaml
new file mode 100644
index 000000000000..ab56fbab6366
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,lh500wx1-sd03.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG Corporation 5" HD TFT LCD panel
+
+maintainers:
+  - Alexandre Hamamdjian <azkali.limited@gmail.com>
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: lg,lh500wx1-sd03
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: 2.8 V analog supply
+
+  vcc-supply:
+    description: 1.8 V logic supply
+
+  backlight: true
+  port: true
+
+  reset-gpios: true
+
+required:
+  - compatible
+  - vdd-supply
+  - vcc-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,lh500wx1-sd03";
+            reg = <0>;
+
+            vdd-supply = <&vdd_2v8_lcd>;
+            vcc-supply = <&vcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+            reset-gpios = <&gpio 59 GPIO_ACTIVE_LOW>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
index ae191bca494a..9e70fc990822 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
@@ -45,8 +45,6 @@ properties:
       - khadas,ts050v2
         # LG ACX467AKM-7 4.95" 1080×1920 LCD Panel
       - lg,acx467akm-7
-        # LG Corporation 5" HD TFT LCD panel
-      - lg,lh500wx1-sd03
         # Lincoln LCD197 5" 1080x1920 LCD panel
       - lincolntech,lcd197
         # Novatek NT37700F 1080x2160 AMOLED panel

-- 
2.56.1


