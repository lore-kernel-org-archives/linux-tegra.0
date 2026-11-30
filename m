Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038947;
	b=MOida7fXej/KZj53/N9vWEWcVW1YfWbElCRbTcO1H/tqvojAjc1PE3BGRdkwdrLKznuI
	 jJraBvX+KsEUi08NaPKAVg+cgEgrdcLrYLiLKXPYTQplYONhRfR0r2CVHLy8g/HD6LbRa
	 eFbhReUFu+tZJnfazyk/rbDnpgzUtNoPsN6H5n8D4H4j2NAvfQYkY7v4k3YXHnjWmc67H
	 TwRF/wLQYHOAlQ8mv/0uO/mpOhG3ygKqAgToJLl0cKnEA1+n4P9kEq+NXqxnJJCW+W8sZ
	 Ca+OEkzejGkqp6CB2DaVGHfx6T7+yimjX7Kjq1I+p0dimbrK6K3UezwADmgr2Yv2RPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XnTrdlNzyICvgmuimNhe4mywc5ug8SM5Gofu+30kgvI=;
	b=VQjduyik3MzNinT4PRpEJagJbH+CxT/v05ixzTRZ2i6IPVIm7DV5cYjVsQ5SWFhYTyAs
	 PF61O2OiNv6p0MhyfSJXYoCb50YqOkxlkniorE2NcDb4AlS+XZeeOL3GR0JEC3CgsmDzW
	 h41zJXnvWIgRXgMirgs3t0ndUi7T8hF97HhJxoVRZQqMaiIPak1I/j68zqpd+nkCbMGHn
	 CUORoADKMYAcD9ucaHw0f7FunCeu1QSC259krhP6QIqNPxbpsFpr23+/drkV9pVec7F8d
	 fAPgRz/LJ/aEm2Wc/3uTCcVk3qJWDWivavQbj6ep88nzIMlsCLftYC77+3JgOZg4NLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrwyHSiB;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C4A606A697
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C4A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrwyHSiB
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so1911822966b.1
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038946; x=1796643746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnTrdlNzyICvgmuimNhe4mywc5ug8SM5Gofu+30kgvI=;
        b=SrwyHSiB2Bd1UQCh7qX1Kg79YKFkQcnKCuByeKcdKdg+ClZMl5j6oVpGKlKjLtZdSu
         udxZgXehPIsWykdHCSYlv9AeLNB8suIPwpV5rnTttVHn9QlwvtR7zpXA93f5x6m2PdeP
         9U/QE7o0jyIK8rz7I1/lnlXDJdgbu/OliSXR4v+XsjKXAY/uXndtlYNSJp2ZbFrrdHRJ
         eyIQ+kAaecSpb3mC3aLJkC1iXE2LvhHjNC+T07XTA0H06vdVmMsIXllYF6H4JnSY82+g
         nL//YGhr0Bp7f1wFvbam95a/aVuUVxAjCwaJVtEudLazC/665lLwu0G8BAGnmkQSLdJY
         NIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038946; x=1796643746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XnTrdlNzyICvgmuimNhe4mywc5ug8SM5Gofu+30kgvI=;
        b=Dmf1+phTimIZdPznwm40sFxbs2/UG7Zr/yU4ovmpBapKC6+ugk8Xaun+cZdD8kbMjL
         h6LAejPlioHFlUn3GmQasoCkacNSjOv69+BotgvJFFxnXBKjTLPWF92O1O2nC9f5Kld0
         UuGu85wqIPqh0Hg/Mo0aKxoV2j+AohvC7M5GvZwCdvArH6BgUQC7vACDkxwzK+Ngjx0L
         5uItqlnwFxF0wCoGKRT+K2NBuEwdmh40g/wYYHxNxc+XAzXv1hpGqIH9UdWnBAEiUqsb
         3I84xzMW9nyUn3eeXwyyKPp7pyHbRIxSgPmen2vGMS3eORKypoUjRXf0jrF69gG5EMAT
         jttg==
X-Forwarded-Encrypted: i=1; AL+hErEswpBURDP2/pCdYniPiXOaFSOOf+ZRL4he8g1ANp2jdx7irBQlmur84R2hNKpIKnv0KiB170XMCMDA8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZS/Ky5XXKJ7wJEdsAG8ZZZPbcAz/Gjts+ZpNZaFMUNzppxUgS
	JxeiPwU+6Mh4imxkMpV1F7XOCG3dje4dWnU3PtoWWWxykiaoc6m8h3RsMVTniw==
X-Gm-Gg: AZFdTZcQ3ngHJQ8g7CfirEj0vTirYDRmVBxYPCBzhwtpha+JsB4XkRTr/oB2T1Ll7//
	E2/mAUJMBXNEkZmD5x8+3eUwq9G6sGn6A0Oz9VqauJ71FjemuA1BdBLuGtiO6JK8YrSwFrwQGW1
	uqCkq7KlJBYTZzvSFLmDdy7KVUzXrxyR7qL7f9ElSci+DFrMp0GCUwS31QtUDmq0z0whD77KGZ2
	3kiUFPWCabSVBeJYdc9HhZHSkUh0/Sw6XljYo2MF3MKQdSPqVmKze64hD2+izZJvTwERLY2gEkn
	iAhZugs8mlAXTa0dC/7CaNMLCuc3EDz4ZOHra2g7W46MoMMm6MZCF82B8iRmidRcFTNPLaDRCIk
	EyUYmC5FL986LRBU9MDCLG6NlnjKW18e4GBekiyRHfD9a6mo99LgAfF62n63v/zKAb/KmklwyMd
	QW0fo4bTHR6iiULHtuM3m090R6HYP0LbJiDN5FWTfx95/fntEEbStMp1FcHNJKdlwNrs5vFGiCt
	i7K+X8nNcGslVOGOdBk9bubOkVPisNrJymHk6FmrYeeHigRX+tZxwxkdLVCs8B9bOMPv4U2SVaQ
	eBF65/IpAeh4oI5lqX+e2y+cC+10w1VxhG6joatGCvedupsi0HhuuNqITouWNF4DQrjMn15vPqK
	qdmMGGmJZxQ==
X-Received: by 2002:a17:907:6d26:b0:c51:50c9:741c with SMTP id a640c23a62f3a-c5150c98208mr2470672966b.10.1796038945520;
        Mon, 30 Nov 2026 03:42:25 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:25 -0800 (PST)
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
Subject: [PATCH v9 06/13] drm/tegra: dc: Add elements required by Tegra MIPI DBI
Date: Mon, 30 Nov 2026 13:41:47 +0200
Message-ID: <20261130114155.72920-7-clamor95@gmail.com>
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

Add DC register definitions with additional fields in preparation for
adding the 8-bit CPU interface (MIPI DBI). Perform some cleanups and
alignments within the scope of this change.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/dc.h | 126 +++++++++++++++++++++++++++++++++----
 1 file changed, 115 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
index 0cb0515968b35..9ff57969dd59b 100644
--- a/drivers/gpu/drm/tegra/dc.h
+++ b/drivers/gpu/drm/tegra/dc.h
@@ -272,14 +272,82 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define  DC_COM_CRC_CONTROL_WAIT (1 << 1)
 #define  DC_COM_CRC_CONTROL_ENABLE (1 << 0)
 #define DC_COM_CRC_CHECKSUM			0x301
-#define DC_COM_PIN_OUTPUT_ENABLE(x) (0x302 + (x))
-#define DC_COM_PIN_OUTPUT_POLARITY(x) (0x306 + (x))
-#define LVS_OUTPUT_POLARITY_LOW (1 << 28)
-#define LHS_OUTPUT_POLARITY_LOW (1 << 30)
-#define DC_COM_PIN_OUTPUT_DATA(x) (0x30a + (x))
-#define DC_COM_PIN_INPUT_ENABLE(x) (0x30e + (x))
-#define DC_COM_PIN_INPUT_DATA(x) (0x312 + (x))
-#define DC_COM_PIN_OUTPUT_SELECT(x) (0x314 + (x))
+
+#define DC_COM_PIN_OUTPUT_ENABLE(x)		(0x302 + (x))
+#define DC_COM_PIN_OUTPUT_POLARITY(x)		(0x306 + (x))
+#define LVS_OUTPUT_POLARITY_LOW			BIT(28)
+#define LHS_OUTPUT_POLARITY_LOW			BIT(30)
+#define DC_COM_PIN_OUTPUT_DATA(x)		(0x30a + (x))
+#define DC_COM_PIN_INPUT_ENABLE(x)		(0x30e + (x))
+#define PIN_REGISTER_INDEX(pin)			((pin) / 16)
+#define PIN_SHIFT(pin)				(((pin) % 16) * 2)
+#define PIN_POS(pin)				BIT(PIN_SHIFT(pin))
+/* Pin unmask is 1 bit above position of the pin in the OUTPUT_DATA register */
+#define PIN_POS_UNMASK(pin)			BIT(PIN_SHIFT(pin) + 1)
+
+#define DC_COM_PIN_INPUT_DATA(x)		(0x312 + (x))
+
+/*
+ * DC_COM_PIN_OUTPUT_SELECT(x) is a set of 7 registers that allow selecting
+ * one of 7 functions for each pin using 3 bits. Clearing all bits sets
+ * the pin to its primary function, while setting them to 1 configures it
+ * as a GPIO output. Other functions are unique to each pin. For details,
+ * check "23.7.17 DC_COM_PIN_OUTPUT_SELECT0_0" in the Tegra30 TRM.
+ */
+#define DC_COM_PIN_OUTPUT_SELECT(x)		(0x314 + (x))
+#define PIN_OUTPUT_SELECT_MASK(x)		(0x7 << (x))
+#define PIN_OUTPUT_SELECT_PRIM(x)		(0 << (x))
+#define PIN_OUTPUT_SELECT_OUT(x)		(1 << (x))
+#define PIN_OUTPUT_SELECT_F2(x)			(2 << (x))
+#define PIN_OUTPUT_SELECT_F3(x)			(3 << (x))
+#define PIN_OUTPUT_SELECT_F4(x)			(4 << (x))
+#define PIN_OUTPUT_SELECT_F5(x)			(5 << (x))
+#define PIN_OUTPUT_SELECT_F6(x)			(6 << (x))
+#define PIN_OUTPUT_SELECT_F7(x)			(7 << (x))
+
+#define PIN_SELECT_REGISTER_INDEX(pin)		((pin) / 8)
+#define PIN_SELECT_SHIFT(pin)			(((pin) % 8) * 4)
+
+#define PIN_LD0					0
+#define PIN_LD1					1
+#define PIN_LD2					2
+#define PIN_LD3					3
+#define PIN_LD4					4
+#define PIN_LD5					5
+#define PIN_LD6					6
+#define PIN_LD7					7
+#define PIN_LD8					8
+#define PIN_LD9					9
+#define PIN_LD10				10
+#define PIN_LD11				11
+#define PIN_LD12				12
+#define PIN_LD13				13
+#define PIN_LD14				14
+#define PIN_LD15				15
+#define PIN_LD16				16
+#define PIN_LD17				17
+#define PIN_LPW0				24
+#define PIN_LPW1				25
+#define PIN_LPW2				26
+#define PIN_LSC0				28
+#define PIN_LSC1				29
+#define PIN_LVS					30
+#define PIN_LHS					31
+#define PIN_LHP0				32
+#define PIN_LHP1				33
+#define PIN_LHP2				34
+#define PIN_LVP0				36
+#define PIN_LVP1				37
+#define PIN_LM0					40
+#define PIN_LM1					41
+#define PIN_LDI					42
+#define PIN_LPP					43
+#define PIN_LSCK				48
+#define PIN_LSDA				49
+#define PIN_LCSN				50
+#define PIN_LDC					51
+#define PIN_LSPI				52
+#define PIN_LSDI				53
 
 #define DC_COM_PIN_MISC_CONTROL			0x31b
 #define DC_COM_PIN_PM0_CONTROL			0x31c
@@ -303,9 +371,15 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define  UNDERFLOW_REPORT_ENABLE (1 << 0)
 
 #define DC_DISP_DISP_SIGNAL_OPTIONS0		0x400
-#define H_PULSE0_ENABLE (1 <<  8)
-#define H_PULSE1_ENABLE (1 << 10)
-#define H_PULSE2_ENABLE (1 << 12)
+#define H_PULSE0_ENABLE				BIT(8)
+#define H_PULSE1_ENABLE				BIT(10)
+#define H_PULSE2_ENABLE				BIT(12)
+#define V_PULSE0_ENABLE				BIT(16)
+#define V_PULSE1_ENABLE				BIT(18)
+#define V_PULSE2_ENABLE				BIT(19)
+#define V_PULSE3_ENABLE				BIT(20)
+#define M0_ENABLE				BIT(24)
+#define M1_ENABLE				BIT(26)
 
 #define DC_DISP_DISP_SIGNAL_OPTIONS1		0x401
 
@@ -456,6 +530,22 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define DC_DISP_SHIFT_CLOCK_OPTIONS		0x431
 #define  SC1_H_QUALIFIER_NONE	(1 << 16)
 #define  SC0_H_QUALIFIER_NONE	(1 <<  0)
+#define  SC0_H_QUALIFIER(x)			(((x) & 0x7) <<  0)
+#define  SC1_H_QUALIFIER(x)			(((x) & 0x7) << 16)
+#define  SC_H_QUALIFIER_DISABLE			0
+#define  SC_H_QUALIFIER_NONE			1
+#define  SC_H_QUALIFIER_HACTIVE			2
+#define  SC_H_QUALIFIER_EXT_HACTIVE		3
+#define  SC_H_QUALIFIER_HPULSE			4
+#define  SC_H_QUALIFIER_EXT_HPULSE		5
+#define  SC0_V_QUALIFIER(x)			(((x) & 0x7) <<  3)
+#define  SC1_V_QUALIFIER(x)			(((x) & 0x7) <<  19)
+#define  SC_V_QUALIFIER_NONE			0
+#define  SC_V_QUALIFIER_RSVD			1
+#define  SC_V_QUALIFIER_VACTIVE			2
+#define  SC_V_QUALIFIER_EXT_VACTIVE		3
+#define  SC_V_QUALIFIER_VPULSE			4
+#define  SC_V_QUALIFIER_EXT_VPULSE		5
 
 #define DC_DISP_DATA_ENABLE_OPTIONS		0x432
 #define DE_SELECT_ACTIVE_BLANK  (0 << 0)
@@ -493,6 +583,20 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define DC_DISP_CURSOR_POSITION_NS		0x441
 
 #define DC_DISP_INIT_SEQ_CONTROL		0x442
+#define SEND_INIT_SEQUENCE			BIT(0)
+#define INIT_SEQUENCE_MODE_SPI			BIT(1)
+#define INIT_SEQUENCE_MODE_PLCD			0
+#define INIT_SEQ_DC_SIGNAL_SHIFT		4
+#define INIT_SEQ_DC_SIGNAL_MASK			(0x7 << INIT_SEQ_DC_SIGNAL_SHIFT)
+#define NO_DC_SIGNAL				0
+#define DC_SIGNAL_VSYNC				1
+#define DC_SIGNAL_VPULSE0			2
+#define DC_SIGNAL_VPULSE1			3
+#define DC_SIGNAL_VPULSE2			4
+#define DC_SIGNAL_VPULSE3			5
+#define INIT_SEQ_DC_CONTROL_SHIFT		7
+#define FRAME_INIT_SEQ_CYCLES_SHIFT		8
+
 #define DC_DISP_SPI_INIT_SEQ_DATA_A		0x443
 #define DC_DISP_SPI_INIT_SEQ_DATA_B		0x444
 #define DC_DISP_SPI_INIT_SEQ_DATA_C		0x445
-- 
2.53.0

