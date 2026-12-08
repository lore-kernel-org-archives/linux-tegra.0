Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733710;
	b=cAJlk/SG18rfS2GD8sBoW1T/Py8vRF2RwxvktPnfGvVyHfb1TcL+fYjV/kpd297PZ+Bx
	 /1BPuvR58l7nIWiIEwzKhGmmP+myIf4L5s2le2PUT2ewAdNI396Yu8CF4LHLXHem6p6dE
	 1AioBsr8mYQaPOtpp2sTnsE9awUGMrumm8pQKJobFaBds4IQEvjbLE6TZnDuzeuEiyRVe
	 m07ePkzDPzyBxQCa81ybeYsXoTOmDjNM8lGSMq1/S0vnsQB1E8xsEouIZybq4zWjKs/4q
	 Vxo6gsxuqUyN2ED5FsmQEj1h8Jkg6AUL//tmbgTTxvhUzvrJbVAIpo+etnT29J1ertQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eC/Wu63LEHoOrR1rhl2nwv/hq7CZhKJUG+jufkpztU4=;
	b=ePUs47LXExqsMKe+oXMpYc8WS9GRIWDSKKZJO+wXJ9ayYuA5Ec5JalLyKT91kOPXyQm/
	 2aymXnW8NYUAcV2lwksB56jKJXT+COMis+ZUT3wFRaBFqRhVYcWzFc0ek5JXamLMb3mo4
	 D6uORHLLB1sV9zlmzWGCTXUXt3HUD+KwsDPyG1QOC7W8J5paUKlSR1pdOm7NhCG041+9C
	 0L+pZtW1QO7wI3a9LfdeXxqfZ2B43ugZKtyWFShKvm6c3qccLBKKMn2Y1dcLTwZ0YmcZc
	 YRjSSSBTWZBJvdkZLlDGPcabfSJBgbBF6ecocyEaU+SoEAPSyUq+RNb60nTLLe7gDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfpCyZhc;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A89606A32F
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfpCyZhc
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55410acdb0so439261666b.1
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733709; x=1797338509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eC/Wu63LEHoOrR1rhl2nwv/hq7CZhKJUG+jufkpztU4=;
        b=VfpCyZhc3Kjyi7liDNb4wFda6WXFEHZg4bEp4kcPUQN4SKVruQiHNtjDocEYG1tGxu
         u/26eLqtcWGQfUlgd1Rpd0ZkI9k0RRFp7gZVjBi33JCENiwp1zroofbszbi+P8s6qu3a
         01n+h6GRG097pUXE1XmKkPRb2E3kRM5kfZje6ePXKnhJ/o2RVavzNb/3LTRPFvN5YLWY
         nwmOkthBWx8hQNYRKPFluOIF9Fc7HV7anoTWdRCZrzLeG5i2qfSTwLoJsgWV0BtXtLt9
         0nEqk743KxE7Q+R6VHeYdNbmHi9oS4qbww1JwQi4DO7sdW1/+XAUeVlP/S75dMP1AdK4
         4ofA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733709; x=1797338509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eC/Wu63LEHoOrR1rhl2nwv/hq7CZhKJUG+jufkpztU4=;
        b=H5rQw8PXfco7WTkLeYN7C7VSCCPiJ6DjgEsTvUirw9Np88+SQmpLlce/Cdsb9O0tLg
         6d770WlIj/PtcVI60QGbyx/PoQtdO4/k0aHQf0vWMRgCrKoR9IP8RMt9kNhWeJo2ZU38
         E3RgKpkzv1WT3gnBmz+ZOuMeAHE34Fv5+x5oXUEiBSM6yexyjeCHMRZ72kYFw/IFkHmZ
         VDXtiWqk4kgBaYqlhwU4c7oqe+2lHLLY7fjSZmGDTCsmvreGqaAu6RDEXW9wiXOyJkp/
         /d0UbiLW36OuHimu1N5ygOgdBQjf6suQSQ38EMgbGF5onouDRkTVqi7TNmGu4/v0Nvtt
         7UAA==
X-Forwarded-Encrypted: i=1; AL+hErEoRn9t9oYcpOIEJ8vmwRET8BfONUfc3iKBnDmm6CO0krU0nY+4TS/H9EaSj8dJZCRfp3/ce0mVntmVWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ySWIQlooNEL9/QznV8XjcwJNFz8d3kSCXX5dponIuaf1sQLRH
	t8yu/g14LM7cwoMuIEZscIj/0thhqrDYS4zNyrpl5e4rv2WE245XwNxK
X-Gm-Gg: AZFdTZci1HiIQMB4WcN7S+c4jylgzdkmJJXaC+34bqXONYi1rV+a5po8UZI3veMsZu1
	qmxMDQmYtVst9ch2ebj+cps3b7ETSKTdBbPStLGUAw9QFhvLAYQ3KHFvyO7bqZW0EPwnqE/1ZOy
	69t68oYuGUURkm+q0phPnejr5u5BJbsDUsTZnmQhh4BjQlBe5MDac5V6DjiOqLgofg7ZEzxJ5nM
	UxuVkbbMv0h3Gcb2u7FYx+U5v/eQZawrndqipPHbK9ZnjgLNBY0MTAWbfM1Bz/Rf/KxgkQGw4OW
	piIK43b6gyWx1ukTt+QdaJi2T+Gv8vV+gr3pQJUOtg2BCgsdGpL6/LMGAr0LcGlVtl4viuCkzYb
	Elp3dvpF1x+gN1atISPDRmIUoIWfPj+F2je8n+QL+tzanbiOhH2rfocx6pgeufrJDhO0yZ/FEgL
	quwVHxE9p5lNWH12Zo3tLnKDujCJYhzwMKmQD00A5Jz0FB4KvmK/my6MrwebyCU3l87EJprGOz+
	3+La+Q1PtFoo+f67lkOG+5synUjg6Bv7n06CoFCPwMP6XfpqUPqce2fiOW/Cr9hBD7kEFHBlUSA
	d+qrfJacSCyUXosMVYEAXrCoEqTVXe7XgkFZOvFnuBgWukOu72pmYDgT5UmdpARSm3SQiQKNWzu
	b1pONyZ0tqg==
X-Received: by 2002:a17:907:2d24:b0:c55:699c:f193 with SMTP id a640c23a62f3a-c55699cf69bmr380510166b.48.1796733708497;
        Tue, 08 Dec 2026 04:41:48 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:47 -0800 (PST)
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
Subject: [PATCH v10 00/12] drm/tegra: Add support for Tegra20/Tegra30 8-bit CPU interface
Date: Tue,  8 Dec 2026 14:41:29 +0200
Message-ID: <20261208124141.181932-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The display controller in Tegra20/30 SoCs features an 8-bit SPI interface
that closely resembles the MIPI DBI Type B protocol and is referred to as
'8-bit CPU'.

Add MIPI DBI bus support along with 2 DBI Type B panels used in
LG Optimus 2X which work with the 8-bit CPU interface.

Convert rgb, dsi, hdmi and sor to use atomic versions of
drm_encoder_helper_funcs needed for bridge state requesting.
Refactor and expand DC header. Add DC parametrization options
needed for fine tuning by bridges. Make panel parsing by
tegra_output_probe() optional and document optional DSI port. 
Add 8-bit CPU interface in form of a bridge linking to RGB port.

---
Changes in v2:
- convert enums in the dc header into definitions list
- add check in RGB if bridge_state is not NULL, if yes, use default flags
- inverted FLAG_PIXDATA_SAMPLE flag setup logic since default value is set to
  be on NEGEDGE while v1 set default to be on POSEDGE
- 8bit-cpu schema renamed to dbi, removed compaible and set as DC child
- expanded list of required properties
- 8bit-cpu bridge remodelled into dbi interface as DC child
- improve gpio handling
- rework attach to get drvdata from parent
- add panel supplies description
- split panel driver into per-panel drivers
- get DBI interface from the patent directly

I have deliberately left GPIO parsing from device tree since it seems to
be the most convenient and mainstream method of working with GPIOs.

Changes in v3:
- rgb: fix default bus_flags to match original behavior
- dbi-schema: remove compatible from required props
  remove dc@54200000 wrapper from example
  restrict dbi nodes for tegra20/tegra30 only
- dbi: remove unused idx from tegra_dbi_priv
  wrap dbi registration in dc with devm_add_action_or_reset()
  separate dbi into separate object
  export tegra_dc_commit() and trace_dc_readl()/dc_readl()

Changes in v4:
- reorder patches to avoid errors on checking dbi schema
- dbi schema renamed to nvidia,tegra20-dbi for consistency
- fix DC_DISP_V_PULSE0_POSITION_* > DC_DISP_V_PULSE1_POSITION_*
- add MODULE_ALIAS
- swap width and height in panels
- dropped use of init-sequence and gpios
- dbi driver reworked to use only DC to operate pins

Changes in v5:
- added commit modelling DBI bus (suggested by Mikko Perttunen)
- hitachi and lg panels converted to mipi_dbi_driver
- dc header refactored and completed
- added commit documenting DSI controller port
- added commit which converts drm_encoder_helper_funcs to use atomic
  enable/disable
- added commit which makes panel parsing in tegra_output_probe() optional
- dbi command/data converted to enum
- dc com pins are now backed up into drivers private structure
- magic numbers replaced with pin defines
- dropped tegra_dc_readl() from tegra_dbi_pin_set
- tegra_dbi_pin_set() accepts boolean third argument
- tegra_dbi_write() second argument converted to use tegra_dbi_dc_signal enum
- used field_get() to extract pin value
- extended comment regarding init sequence
- nvidia,index > generic reg property
- adjusted tegra_dbi_atomic_enable() to properly handle shadowed registers
- switched to use of_drm_get_bridge_by_endpoint() since panels are auto-wrapped
  into bridge now
- added support for mipi_dbi_host_ops
- added resource managed helper to register DBI device and provided to DC via
  header
- dbi.o built with all other tegra drm files

Changes in v6:
- improved descriptions of new framework
- mipi dbi bus commit authorship was changed with Mikko's permission
- panel commits swapped with mipi dbi panel conversion commits
- fixed tegra_output_probe() for hdmi
- added CONFIG_DRM_MIPI_DBI select into CONFIG_DRM_TEGRA
- devm_drm_bridge_add() moved into bridge probe to avoid possible issues with
  deferred panel probing
- setting LDC pin to V Pulse 1 moved before GPIO pin reconfiguration
- DC_CMD_STATE_ACCESS is set to read and write in tegra_dbi_atomic_disable()
- platform_driver_register() does not error out if driver is registered

Changes in v7:
- reduce changes in the panels when converting to mipi dbi
- dropped of_node_get() in devm_mipi_dbi_device_register
- remove enable()/disable() operations and add prep prev bridge flag
- drop add DC header changes, add only strictly needed by the dbi
- dropped tegra_dbi_iface and reg_entry enums
- dropped reg from struct tegra_dbi_priv, com_pin_backup converted to u32
- interface dropped from struct tegra_dbi_interface and init call added
- BIT macro converted to PIN_UNMASK in the tegra_dbi_pin_set()
- init functions and tegra_dbi_interface structure moved before probe
- tegra_dbi_atomic_enable() split into pre_enable() and enable() phases
  to squeeze interface into existing framework
- DC_CMD_STATE_ACCESS and setting active true moved into init functions
- reg reading moved before bridge allocation
- reg renamed to nvidia,interface

Changes in v8:
- return of_node_get() in devm_mipi_dbi_device_register
- add mipi_dbi_write_buffer_multi() and mipi_dbi_write_seq_multi()
- remove return doc from void function
- replace disable() removal in panel with mipi_dbi_write_seq_multi() conversion
- removed of_node_get() in tegra_dc_dbi_probe() for dbi node
- switch to drm_bridge_clear_and_put() in tegra_dbi_host_detach()
- add check if DC is idle before reconfiguring pins
- restored original tegra_dbi_atomic_disable() operation from v5

Changes in v9:
- store dbi node pointed in the driver's private structure
- add tegra_dbi_stop_dc() helper
- clarify "Set LDC pin to V Pulse 1" comment
- add check for next_bridge != NULL in enable and disable 
- add probe, remove and shutdown directly into mipi_dbi_device_pm_ops
- removed match and uevent wrappers
- fixed function documentation
- switched to imroved PIN macros (suggested by Mikko Perttunen)
- switched encoder->crtc into conn_state->crtc
- switched struct tegra_dbi_pin to plain u32
- added unified tegra_dbi_init_interface()
- added and documented nvidia,contiguous-rgb-pins property

Changes in v10:
- added driver check into mipi_dbi_bus_shutdown()
- switched to PIN_VALUE_BIT and PIN_UNMASK_BIT macros
- fixed drm helpers in encoder_disable calls of dsi, hdmi and sor
- DISP_ALIGNMENT configuration moved into DBI bridge
- added bus flag checks into rgb atomic_check()
- in dbi base_color_size and disp_data_alignment are determined in
  the attach callback based on bus_width
- dropped nvidia,contiguous-rgb-pins property
---

Svyatoslav Ryhel (12):
  drm: Add MIPI DBI bus support for MIPI DBI Type A and B
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
    mipi_dbi_write_seq_multi()
  drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
  drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
  drm/tegra: dc: Add elements required by Tegra MIPI DBI
  dt-bindings: display: tegra: Document Tegra20 DSI port
  drm/tegra: output: Make panel parsing configurable
  drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
  drm/tegra: rgb: Parameterize configuration based on bus flags
  dt-bindings: display: tegra: Document 8-bit CPU parallel interface
  drm/tegra: Add support for 8-bit CPU interface

 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +
 .../display/tegra/nvidia,tegra20-dsi.yaml     |   6 +
 drivers/gpu/drm/Makefile                      |   2 +-
 drivers/gpu/drm/drm_mipi_dbi_bus.c            | 270 +++++++++
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 241 ++++----
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c     | 121 ++--
 drivers/gpu/drm/tegra/Kconfig                 |   1 +
 drivers/gpu/drm/tegra/Makefile                |   1 +
 drivers/gpu/drm/tegra/dbi.c                   | 569 ++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c                    |   4 +
 drivers/gpu/drm/tegra/dc.h                    | 129 +++-
 drivers/gpu/drm/tegra/drm.h                   |   2 +-
 drivers/gpu/drm/tegra/dsi.c                   |  57 +-
 drivers/gpu/drm/tegra/hdmi.c                  |  33 +-
 drivers/gpu/drm/tegra/output.c                |  52 +-
 drivers/gpu/drm/tegra/rgb.c                   |  74 ++-
 drivers/gpu/drm/tegra/sor.c                   |  64 +-
 include/drm/drm_mipi_dbi_bus.h                | 148 +++++
 19 files changed, 1614 insertions(+), 283 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
 create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
 create mode 100644 drivers/gpu/drm/tegra/dbi.c
 create mode 100644 include/drm/drm_mipi_dbi_bus.h

-- 
2.53.0

