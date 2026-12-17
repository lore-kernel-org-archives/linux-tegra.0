Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482149;
	b=X+RG0U1xV9EWOI8eQ4IW/Q4PeB1Ch79fov6nAZR88w2nUBjU6sOD9O+brwfwSKSEIi+5
	 HBetl4T9rTDA9snH8R6/gjhPXIBM42Lbtro1sKNMw9dOUJD43rzqqvkwIlfJYN59L+g13
	 4megNLOK0l1yP/JRaioExUMG80iqz2gXjOFkHvkKrwvR+NMJ6wdSGBfw9gN6AcNmhsSh2
	 025dsP2DlGIMMFpLehpqyF3WPOCTOk0Iw2j2krvOhXg28JmKkBL9ouP5CWPLz7fn/+K2b
	 G2ezPT9fLxEy//BCA68TRhMECmuSFb1Uu4OBmtpcOZ/YJyXiUT7L0X4WM2rbfwj7eMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kYoFZePCL1x6xGMv5N0DYyqU8FyAEq0HYbvNamuZ2gI=;
	b=w+lamgtpAnfAj/DPlGjalJepORgBf5P8hx28mw6OD02vplf8GzcT7BmWsRtTbeSgR+nz
	 RwwONW5CvH4SmhmcHjTHEQgXG6U3+aKc4KA7XFcgIVDutmCx+AxOcNM162Uxro1CmJBjK
	 Bg+ABCtJuIFWQl+qp58O02Vk8kRhGzRK0NNmnxRbsMiasj9wIgfCDQxZ1nLfNqk6dksox
	 +pSAUs3BYItwgyL+/k0C2jUC5qELQ8g9uM99G6wKfr4ScA79vkjhvfHL90QNe/CLlZ94M
	 G7TiP6AOTFdY5DEh6l7VT0SKMcd5vRf7SYHEgM2IsB43yfin1s+3tjEwXsCzMWd45ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdaCPNuH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E1D606A320
	for <linux-tegra@vger.kernel.org>; Thu, 17 Dec 2026 04:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E1D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdaCPNuH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so2477995e9.0
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 20:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482147; x=1798086947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kYoFZePCL1x6xGMv5N0DYyqU8FyAEq0HYbvNamuZ2gI=;
        b=BdaCPNuHn2Blzpjw+NWX+9MUh9kDnlX/qWP7MCdAzFeSlPBmQ0bT3vZ02NQE1+e3p0
         IQN2JOfToTto5fkqB7qpH0ErowevK/L0vSLaPuAJdplQILFznslBb9BjirAoXsL5C+YZ
         A8/tRneelQa9LjMbkXXFQKCrzVeRhaky2QHUYcz764qS2GiO3Zs37+LONcdY+VHbTddb
         FGg5gdwGEh+yoZc4VMFr9j/gqtZhspMObgTuoaxNY7cYBdy7i/nsY6LouARJnnxNc1Cr
         Tt0ISqg966++hJu1HGBJ5XfLxtr22mdkJwwIzTkvn9tHcGK/Skg+oFzBhJJSUOal+YOk
         3lqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482147; x=1798086947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYoFZePCL1x6xGMv5N0DYyqU8FyAEq0HYbvNamuZ2gI=;
        b=mTjJ8W66Dxlxcnd9Kt7xVeBNYPejrexJyz8kVwtoZHwXOPn76w3dZr6HrUNPZRHyhZ
         bc4oMD2ZST2kiH05g1kaUWtqnIXSWrZh5sRrgF1PAsK3MYPzjhQi+KyBaI2h2SDJkSS/
         4smV5NqHGL2rvocPkiOP0m3RSZCsnFMlLfL4IpRikuFo+16r3E4/YbyrJqVCRc8IBbCF
         iUpYkl0Ic+v3rZs29KHC14cGPQLt7tgHdcFZsovd5BN9bOkq+jxr5Gkvng8XdwltA/1p
         7DdA3ZPwdtfXoePqheJPASpjYlnpdwqVFaCOZm+TYTjsoEysH3RN9gufoXciJnnlFrjg
         LbZQ==
X-Forwarded-Encrypted: i=1; AL+hErHBzKeFdW40lnWY5mqZMurNt3dKX90a+bbpuoI4SkH5G9NRTobi0hZYr+nu46gtOMzWy2yJSHKmeoQc7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/U5/9oMuhaLxzYBCEKi4pRjokQ4RtrssHnsI84y3eZ0zXe7on
	Rm+8pWue1FPKtRVJADgGd7vnHWWOtRyYMVlZXBc1reW6xxAAwdsRbqjX
X-Gm-Gg: AZFdTZf4Vodu9tlFWtW8fMZX5ogC0o4vJkLi1Uqhb8I9qrAVliXg0P3vY5eGqKO2mCo
	KGubgk8wQ4rnv5MOyAfG4OW0BVPbSCWrNDXMoMvXcJ49sUVQjh1KHI3IXN0z/tGgToaBEs/6GzE
	GVh4I6xyGuMBwT6lTWnqhuCwV+x+0i4UQeLuWLJBNdkUOiVwXDYbtJjZ3a7NNVeoEZxlXaRhpJq
	II760nmvb2DFyq3gFreASqKEarGJer4bXtq+vVfipekmU6wNb25yLCG5V7runAmK3BwLgGhXk3e
	QfMRLFF66wSEeCYHrTvfWXV865iaXdUEuSP3DjSsEd9XbtEXaeMscNeIPGIMndb6b1O0oJSeZn2
	XrJR5rM8Nu+pj5eVLinj5iNEIxL8f3A9GybyaBC5HFsiF9KJPl6x4arlS0FPP8lBkzV0tx5Qrcd
	b1SNxgjBgZiiFvaeMfND3PT4C6OMn8MpRWcCyeUWxQk6kaBVALJMUjUkCEjqYXRDLSD80WYB5ri
	STpfIYaS7jLtDubE6M1gM++HdBjr6dO6fFRUtExDJGJ9/Zk+icNRrwltZKASof8H4Gaye0uuS2H
	6uzG4F47D3Yvn+VzUBB4e8jIKLs25duczRjVhGaUaxNW5EwFkEo00KJGFFJG85+YhxTqFm0HAb6
	fqpQYlD76iG9k10NkfJKG0TVYeZY1gBa9nw6Ix1UZ/WThngwcNelQqq8=
X-Received: by 2002:a05:600c:4ec7:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bd9e0a5fa3mr10620195e9.5.1797482147121;
        Wed, 16 Dec 2026 20:35:47 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm188325125e9.14.2026.12.16.20.35.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 20:35:46 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: thierry.reding@kernel.org
Cc: jonathanh@nvidia.com,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH] stagging: make csi structs more readable
Date: Thu, 17 Dec 2026 05:35:38 +0100
Message-ID: <20261217043538.56221-1-petr.nemec11111@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Signed-off-by: JustDrven <petr.nemec11111@gmail.com>
---
 drivers/staging/media/tegra-video/csi.c | 26 ++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/staging/media/tegra-video/csi.c b/drivers/staging/media/tegra-video/csi.c
index a18515c45320..e996f43c8c72 100644
--- a/drivers/staging/media/tegra-video/csi.c
+++ b/drivers/staging/media/tegra-video/csi.c
@@ -28,25 +28,25 @@
  */
 static const struct v4l2_mbus_framefmt tegra_csi_tpg_fmts[] = {
 	{
-		TEGRA_DEF_WIDTH,
-		TEGRA_DEF_HEIGHT,
-		MEDIA_BUS_FMT_SRGGB10_1X10,
-		V4L2_FIELD_NONE,
-		V4L2_COLORSPACE_SRGB
+		.width		= TEGRA_DEF_WIDTH,
+		.height 	= TEGRA_DEF_HEIGHT,
+		.code 		= MEDIA_BUS_FMT_SRGGB10_1X10,
+		.field		= V4L2_FIELD_NONE,
+		.colorspace	= V4L2_COLORSPACE_SRGB
 	},
 	{
-		TEGRA_DEF_WIDTH,
-		TEGRA_DEF_HEIGHT,
-		MEDIA_BUS_FMT_RGB888_1X32_PADHI,
-		V4L2_FIELD_NONE,
-		V4L2_COLORSPACE_SRGB
+		.width		= TEGRA_DEF_WIDTH,
+		.height 	= TEGRA_DEF_HEIGHT,
+		.code 		= MEDIA_BUS_FMT_RGB888_1X32_PADHI,
+		.field		= V4L2_FIELD_NONE,
+		.colorspace	= V4L2_COLORSPACE_SRGB
 	},
 };
 
 static const struct v4l2_frmsize_discrete tegra_csi_tpg_sizes[] = {
-	{ 1280, 720 },
-	{ 1920, 1080 },
-	{ 3840, 2160 },
+	{ .width = 1280, .height = 720 },
+	{ .width = 1920, .height = 1080 },
+	{ .width = 3840, .height = 2160 },
 };
 
 /*
-- 
2.56.1

