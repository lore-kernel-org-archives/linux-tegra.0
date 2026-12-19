Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677127;
	b=Bc69RwYt/DHJQnnUtoNf6uGiG+PAcsWzsfWvVrQMLM9LXmyJed4B6H+4rKF7W/u7yLFd
	 t5nljjlUflAiyVpU2nYAyQF839yLdqItfPqFRcjpVCTQUHP/+lE66RTyrRDZTkK4a8vLL
	 88ihAfsty7IdZtzcV4ABNOQBpQ7mOPmM7qbojAs+yPAQB9J8MYd7asdItDP6sIU2BFXFq
	 tu1TMf0RRI5/Ek6JZ6jLjVHRaSinWBXDE5V0ktdUb1VFw30I0mMB+elM8+YnplJAjo9NO
	 ANflofEm+dNNxlGGn5KhMtEUqVySsPzENRczgJCqE1t4CH4yvPL5GrlnV8xXqKhq2lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677127;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CwKdqVClCOgqnxN4mDKlVVLuTNkymVeKsrOum1n4KMo=;
	b=ydK3/VjD1zfD1QJzSGhtpD7N0ocq4Guw1khiejmKqSEFb7z81Vpc9fq7o5Y4KMDvUNh4
	 JSf+eserRxOQL6PVOnBeKomDB8OsNzltYRZsXcytvLpOyBazPQGX3GSE4yVMdJRekApI8
	 DYwJwlaDkYxcHC5umVGjDR1/FX3YfLSepEWJrVpAhMauEngKy2g6amHhH4J4seNHdTqvy
	 iBEd5rqlIAy5tTg8pxnVTgbRvv8zkcryj1GFZVOlZaTXLevy6qcVuKd92ICPxp4wHu2js
	 Jd+C/Dpk7GStxi9mTTwnbNkAffBRSTziIy5Jap45I2ZvHeMqbbiiiONyylGyzAlQx9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFg5kNaK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6B8606A32F;
	Sat, 19 Dec 2026 10:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFg5kNaK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677127;
	b=Z+U8BHpHAlWAbpvmycvmwZaqfJE3FR09ozt3YZu6BrG9XLmk1cC0ko6MYpj/2Ms8LeLq
	 VT2FuYxB8fQ5oCyRwbRnlUW1q1IBZglZgYaAwUQP3sc7PMFZBsv1l54XOE7WVozjVUZ1A
	 7famwDBUa9Hw/C0hnFWRLD22srTO98aD2ldKKctZ3JK3fgkqW+dEkbTebInr2nkVUb1kF
	 JN4idxdjhNyjfPCM+vZRAWXGVCDIchkNnPbCfqhIln4bswn5vKoZU3niG2ddRr2vDhO+a
	 NHkWP/RnKxuijCApHNpThnbzYpLTPFCWoeicbarxeBq0+V8rexGkr1aBAEp5An14H2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677127;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CwKdqVClCOgqnxN4mDKlVVLuTNkymVeKsrOum1n4KMo=;
	b=HGlkr0jxEncjlMENvdmy56/ouPVaebin1g12ylys/hFQ3iomBlISsvbK86Yzw5/yWswi
	 jW5NUlW/uZe/Rgqtx0FHhW9uaAZh3dIpfupUn6Edm7sleq3lQaNjshC9y88CjIrncxl0E
	 axtd3aTnh/R/Dt5v8YbZL1OL5od92ggcDVSfn8uus3Y1a4O8jjDHirKnv5bSSsDnGm8i1
	 AIoUaU4kptW9/dksagOuKhn/+9pkPuzy42b1Pb7SnEXryLNr7ZLZPJAl0q9IqV7cCD8cA
	 +I+ImXgVQO2SDqEFbYu6LgCNopkkNHYh1b+qtFN74orZfxNvbdWo9TQVFgTY4NJmMTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19E521F000DA;
	Sat, 19 Dec 2026 10:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677127;
	bh=CwKdqVClCOgqnxN4mDKlVVLuTNkymVeKsrOum1n4KMo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BFg5kNaKRdUTikUm8k2zkSdrTqI+WAZM2k+Sas/gFT/PY7HieNizfFBflE8EoUkUB
	 UcbvxDVgSpcBsnu3SeY9+ZNmiic7vuJ39dCxcPjFhpjk0eFduuHMvCUWOybOUk6954
	 N/Yn57+WXo4t5O5uxyJ0zxbrFCHm4TbXcQBy5ZUCwuoAbcZMnnqnJ/FfAUwvXEGcIz
	 LftMMoYi68jZhIL9pkO7dYxOJH09p2yCHSLPCuE7jTc3BkyEroiMhdJfqn30wzbrmI
	 XCAejbXAbQcDof2gOzoBp6zqa2lkpwiqs2ig8tiKWOVNBQVTdgYQuSYC+JVkeMR84h
	 bNn0qj1wvkpWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D35355804;
	Sat, 19 Dec 2026 10:45:26 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:45:26 +0700
Subject: [PATCH 1/2] dt-bindings: usb: Add the NVIDIA SHIELD Portable
 controller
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
Message-Id: <20261219-shield-portable-controller-v1-1-3cd2ef619009@gmail.com>
References: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
In-Reply-To: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 Matthias Kaehlcke <mka@chromium.org>
Cc: linux-tegra@vger.kernel.org, linux-usb@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677125; l=1844;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=o+zRMDnspkPGr6Zt4s4N7clUQ/28sO8Ynao2o5CNIrA=;
 b=rcw5Nmp5a6Y+tXModpF/+Bc4zYRzx+KCwgQgPkdYy33VcATPt+4xP7NKatSp+eEmUfcrHpY+M
 VQdb4YL4DZ3BAQ7dgkGk71wo99Ax6RYlGJ0Qneb5AiOwZ62bc1/jHax
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The buttons and sticks of the NVIDIA SHIELD Portable are read by a
microcontroller that sits on a USB host port of the SoC and has its
reset line on a GPIO. Describe it so the reset can be handled.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 .../usb/nvidia,shield-portable-controller.yaml     | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/nvidia,shield-portable-controller.yaml b/Documentation/devicetree/bindings/usb/nvidia,shield-portable-controller.yaml
new file mode 100644
index 000000000000..f6f9532022dd
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/nvidia,shield-portable-controller.yaml
@@ -0,0 +1,49 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/nvidia,shield-portable-controller.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NVIDIA SHIELD Portable built-in controller
+
+maintainers:
+  - Alexandre Hamamdjian <azkali.limited@gmail.com>
+
+description:
+  The buttons and sticks of the NVIDIA SHIELD Portable are read by a
+  microcontroller wired to one of the USB host ports of the SoC. Its reset
+  line is driven by a GPIO.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb955,7203
+
+  reg: true
+
+  reset-gpios:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - reset-gpios
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        gamepad@1 {
+            compatible = "usb955,7203";
+            reg = <1>;
+            reset-gpios = <&gpio 60 GPIO_ACTIVE_LOW>;
+        };
+    };

-- 
2.56.1


